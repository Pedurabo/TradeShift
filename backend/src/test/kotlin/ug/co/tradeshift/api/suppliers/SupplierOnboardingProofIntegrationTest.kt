package ug.co.tradeshift.api.suppliers

import org.junit.jupiter.api.BeforeEach
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertThrows
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.boot.test.context.SpringBootTest
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc
import org.springframework.dao.DataIntegrityViolationException
import org.springframework.http.MediaType
import org.springframework.http.HttpStatus
import org.springframework.web.server.ResponseStatusException
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt
import org.springframework.test.web.servlet.MockMvc
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.*

@SpringBootTest(properties = ["tradeshift.proof.supplier-onboarding.enabled=true"])
@AutoConfigureMockMvc
class SupplierOnboardingProofIntegrationTest @Autowired constructor(
    private val mvc: MockMvc, private val jdbc: JdbcTemplate, private val service: SupplierOnboardingProofService
) {
    private val path = "/api/v1/organizations/org-s/supplier-application"
    private fun draft(version: Int) = """{"expectedVersion":$version,"displayName":"Synthetic Supplier","countryCode":"CN","supplierType":"MANUFACTURER","proposedCategory":"PACKAGING_OFFICE_SUPPLIES"}"""
    private fun putDraft(version: Int, user: String = "owner", url: String = path) =
        put("$url/draft").contentType(MediaType.APPLICATION_JSON).content(draft(version)).with(jwt().jwt { it.subject(user) })
    private fun submit(version: Int) = post("$path/submit").contentType(MediaType.APPLICATION_JSON)
        .content("""{"expectedVersion":$version}""").with(jwt().jwt { it.subject("owner") })

    @BeforeEach
    fun seed() {
        jdbc.update("DELETE FROM proof_supplier_application_event")
        jdbc.update("DELETE FROM proof_supplier_application")
        jdbc.update("DELETE FROM organization_record")
        jdbc.update("DELETE FROM organization_membership")
        for ((user, org, role) in listOf(Triple("owner", "org-s", "SUPPLIER_OWNER"), Triple("sales", "org-s", "SUPPLIER_MEMBER"), Triple("buyer", "org-s", "BUYER_OWNER"), Triple("other", "org-other", "SUPPLIER_OWNER"))) {
            jdbc.update("INSERT INTO organization_membership (user_id, organization_id, role, active) VALUES (?, ?, ?, TRUE)", user, org, role)
        }
    }

    @Test
    fun explicitlyDisabledProofDeniesEvenSupplierOwner() {
        val disabled = SupplierOnboardingProofService(jdbc, false)
        val error = assertThrows(ResponseStatusException::class.java) { disabled.read("owner", "org-s") }
        assertEquals(HttpStatus.NOT_FOUND, error.statusCode)
    }

    @Test
    fun emptyApplicationIsNotAReviewDecision() {
        mvc.perform(get(path).with(jwt().jwt { it.subject("owner") })).andExpect(status().isOk)
            .andExpect(jsonPath("$.organizationId").value("org-s")).andExpect(jsonPath("$.application").doesNotExist())
            .andExpect(header().string("Cache-Control", org.hamcrest.Matchers.containsString("no-store")))
    }

    @Test
    fun draftSaveEditAndSubmitAreVersionedPrivateAndAudited() {
        mvc.perform(putDraft(0)).andExpect(status().isOk).andExpect(jsonPath("$.application.status").value("DRAFT"))
            .andExpect(jsonPath("$.application.version").value(1))
        mvc.perform(putDraft(1)).andExpect(status().isOk).andExpect(jsonPath("$.application.version").value(2))
        mvc.perform(submit(2)).andExpect(status().isOk).andExpect(jsonPath("$.application.status").value("SUBMITTED_PENDING"))
            .andExpect(jsonPath("$.application.version").value(3)).andExpect(jsonPath("$.application.publicationStatus").value("PRIVATE"))
            .andExpect(jsonPath("$.application.evidenceStatus").value("NOT_ASSESSED"))
        mvc.perform(get(path).with(jwt().jwt { it.subject("owner") })).andExpect(status().isOk)
            .andExpect(jsonPath("$.application.version").value(3))
        assertEquals(listOf("DRAFT_SAVED", "DRAFT_SAVED", "SYNTHETIC_SUBMITTED"), jdbc.queryForList("SELECT event_type FROM proof_supplier_application_event ORDER BY application_version", String::class.java))
    }

    @Test
    fun staleDuplicateAndPostSubmissionCommandsDoNotMutate() {
        mvc.perform(putDraft(0)).andExpect(status().isOk)
        mvc.perform(putDraft(0)).andExpect(status().isConflict)
        mvc.perform(submit(0)).andExpect(status().isConflict)
        mvc.perform(submit(1)).andExpect(status().isOk)
        mvc.perform(submit(1)).andExpect(status().isConflict)
        mvc.perform(putDraft(2)).andExpect(status().isConflict)
        assertEquals(2, jdbc.queryForObject("SELECT COUNT(*) FROM proof_supplier_application_event", Int::class.java) ?: -1)
    }

    @Test
    fun foreignActiveMemberAndNonOwnerRolesCannotReadOrWrite() {
        mvc.perform(putDraft(0)).andExpect(status().isOk)
        for (user in listOf("other", "sales", "buyer")) {
            mvc.perform(get(path).with(jwt().jwt { it.subject(user) })).andExpect(status().isForbidden)
            mvc.perform(putDraft(1, user)).andExpect(status().isForbidden)
        }
    }

    @Test
    fun revokedOwnerCannotContinueUsingRetainedVersion() {
        mvc.perform(putDraft(0)).andExpect(status().isOk)
        jdbc.update("UPDATE organization_membership SET active = FALSE WHERE user_id = 'owner' AND organization_id = 'org-s'")
        mvc.perform(putDraft(1)).andExpect(status().isForbidden)
        mvc.perform(submit(1)).andExpect(status().isForbidden)
    }

    @Test
    fun anonymousAndUnsupportedMethodsAreDenied() {
        mvc.perform(get(path)).andExpect(status().isUnauthorized)
        mvc.perform(put("$path/draft").contentType(MediaType.APPLICATION_JSON).content(draft(0))).andExpect(status().isUnauthorized)
        mvc.perform(post("$path/approve").with(jwt().jwt { it.subject("owner") })).andExpect(status().isForbidden)
    }

    @Test
    fun roleAndStateInjectionOrNonSyntheticNameAreRejected() {
        for (body in listOf(draft(0).replace("Synthetic Supplier", "Real business"), draft(0).replace("MANUFACTURER", "UNKNOWN"), draft(0).dropLast(1) + ",\"status\":\"APPROVED\"}")) {
            mvc.perform(put("$path/draft").contentType(MediaType.APPLICATION_JSON).content(body).with(jwt().jwt { it.subject("owner") })).andExpect(status().isBadRequest)
        }
        assertEquals(0, jdbc.queryForObject("SELECT COUNT(*) FROM proof_supplier_application", Int::class.java) ?: -1)
    }

    @Test
    fun submissionDoesNotPublishSupplierProfile() {
        mvc.perform(putDraft(0)).andExpect(status().isOk)
        mvc.perform(submit(1)).andExpect(status().isOk)
        mvc.perform(get("/api/v1/public/suppliers")).andExpect(status().isOk)
            .andExpect(jsonPath("$.length()").value(3))
            .andExpect(jsonPath("$[?(@.name == 'Synthetic Supplier')]").isEmpty())
    }

    @Test
    fun auditInsertFailureRollsBackDraftVersion() {
        mvc.perform(putDraft(0)).andExpect(status().isOk)
        jdbc.update("INSERT INTO proof_supplier_application_event (organization_id, application_version, actor_id, event_type, occurred_at) VALUES ('org-s', 2, 'test-fixture', 'DRAFT_SAVED', 'fixture')")
        val input = mapOf("expectedVersion" to 1, "displayName" to "Synthetic Changed", "countryCode" to "CN", "supplierType" to "MANUFACTURER", "proposedCategory" to "PACKAGING_OFFICE_SUPPLIES")
        assertThrows(DataIntegrityViolationException::class.java) { service.saveDraft("owner", "org-s", input) }
        assertEquals(1, jdbc.queryForObject("SELECT version FROM proof_supplier_application WHERE organization_id = 'org-s'", Int::class.java) ?: -1)
        assertEquals("Synthetic Supplier", jdbc.queryForObject("SELECT display_name FROM proof_supplier_application WHERE organization_id = 'org-s'", String::class.java))
    }
}
