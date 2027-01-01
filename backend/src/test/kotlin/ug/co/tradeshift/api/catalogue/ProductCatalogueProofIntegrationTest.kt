package ug.co.tradeshift.api.catalogue

import org.junit.jupiter.api.BeforeEach
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertThrows
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.boot.test.context.SpringBootTest
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc
import org.springframework.dao.DataIntegrityViolationException
import org.springframework.http.HttpStatus
import org.springframework.http.MediaType
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt
import org.springframework.test.web.servlet.MockMvc
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.*
import org.springframework.web.server.ResponseStatusException

@SpringBootTest(properties = ["tradeshift.proof.catalogue.enabled=true"])
@AutoConfigureMockMvc
class ProductCatalogueProofIntegrationTest @Autowired constructor(
    private val mvc: MockMvc, private val jdbc: JdbcTemplate, private val service: ProductCatalogueProofService
) {
    private val path = "/api/v1/organizations/org-s/product-drafts"
    private val id = "01234567-89ab-4cde-8f01-23456789abcd"
    private val otherId = "01234567-89ab-4cde-8f01-23456789abce"
    private fun body(version: Int, name: String = "Synthetic packaging") = """{"expectedVersion":$version,"name":"$name","description":"Sample carton","originCountry":"CN","minimumOrderQuantity":100,"unit":"BOX","leadTimeDays":14,"indicativePrice":"12.50","currency":"USD"}"""
    private fun save(version: Int, user: String = "owner", url: String = path, draftId: String = id) = put("$url/$draftId").contentType(MediaType.APPLICATION_JSON).content(body(version)).with(jwt().jwt { it.subject(user) })
    private fun archive(version: Int) = post("$path/$id/archive").contentType(MediaType.APPLICATION_JSON).content("""{"expectedVersion":$version}""").with(jwt().jwt { it.subject("owner") })
    @BeforeEach
    fun seed() {
        jdbc.update("DELETE FROM proof_product_draft_event")
        jdbc.update("DELETE FROM proof_product_draft")
        jdbc.update("DELETE FROM proof_supplier_application_event")
        jdbc.update("DELETE FROM proof_supplier_application")
        jdbc.update("DELETE FROM organization_record")
        jdbc.update("DELETE FROM organization_membership")
        for ((user, org, role) in listOf(Triple("owner", "org-s", "SUPPLIER_OWNER"), Triple("sales", "org-s", "SUPPLIER_MEMBER"), Triple("other", "org-other", "SUPPLIER_OWNER"), Triple("pending", "org-pending", "SUPPLIER_OWNER"))) {
            jdbc.update("INSERT INTO organization_membership (user_id, organization_id, role, active) VALUES (?, ?, ?, TRUE)", user, org, role)
        }
        for ((org, status) in listOf("org-s" to "SUBMITTED_PENDING", "org-other" to "SUBMITTED_PENDING", "org-pending" to "DRAFT")) {
            jdbc.update("INSERT INTO proof_supplier_application (organization_id, display_name, country_code, supplier_type, proposed_category, status, version, updated_at) VALUES (?, 'Synthetic supplier', 'CN', 'MANUFACTURER', 'PACKAGING_OFFICE_SUPPLIES', ?, 1, 'fixture')", org, status)
        }
    }

    @Test
    fun defaultDisabledServiceRejectsEvenAuthorisedOwner() {
        val disabled = ProductCatalogueProofService(jdbc, false)
        assertEquals(HttpStatus.NOT_FOUND, assertThrows(ResponseStatusException::class.java) { disabled.list("owner", "org-s") }.statusCode)
    }

    @Test
    fun listEmptyAndDraftCreationDerivePrivateCategoryAndVersion() {
        mvc.perform(get(path).with(jwt().jwt { it.subject("owner") })).andExpect(status().isOk)
            .andExpect(jsonPath("$.drafts.length()").value(0)).andExpect(header().string("Cache-Control", org.hamcrest.Matchers.containsString("no-store")))
        mvc.perform(save(0)).andExpect(status().isOk).andExpect(jsonPath("$.version").value(1)).andExpect(jsonPath("$.category").value("PACKAGING_OFFICE_SUPPLIES"))
            .andExpect(jsonPath("$.publicationStatus").value("PRIVATE")).andExpect(jsonPath("$.indicativePrice").value("12.50"))
        mvc.perform(save(0, draftId = otherId)).andExpect(status().isOk)
        mvc.perform(get(path).with(jwt().jwt { it.subject("owner") })).andExpect(jsonPath("$.drafts.length()").value(2))
    }

    @Test
    fun editAndArchiveAreVersionedAndAuditEventsAreAtomic() {
        mvc.perform(save(0)).andExpect(status().isOk)
        mvc.perform(put("$path/$id").contentType(MediaType.APPLICATION_JSON).content(body(1, "Synthetic revised packaging")).with(jwt().jwt { it.subject("owner") }))
            .andExpect(status().isOk).andExpect(jsonPath("$.name").value("Synthetic revised packaging")).andExpect(jsonPath("$.version").value(2))
        mvc.perform(archive(2)).andExpect(status().isOk).andExpect(jsonPath("$.status").value("ARCHIVED")).andExpect(jsonPath("$.version").value(3))
        assertEquals(listOf("DRAFT_SAVED", "DRAFT_SAVED", "DRAFT_ARCHIVED"), jdbc.queryForList("SELECT event_type FROM proof_product_draft_event WHERE organization_id = 'org-s' ORDER BY draft_version", String::class.java))
        mvc.perform(get(path).with(jwt().jwt { it.subject("owner") })).andExpect(jsonPath("$.drafts[0].status").value("ARCHIVED"))
    }

    @Test
    fun duplicateCreationStaleEditAndArchiveReplayAreRejected() {
        mvc.perform(save(0)).andExpect(status().isOk)
        mvc.perform(save(0)).andExpect(status().isConflict)
        mvc.perform(archive(1)).andExpect(status().isOk)
        mvc.perform(archive(1)).andExpect(status().isConflict)
        mvc.perform(save(2)).andExpect(status().isConflict)
        assertEquals(2, jdbc.queryForObject("SELECT COUNT(*) FROM proof_product_draft_event", Int::class.java) ?: -1)
    }

    @Test
    fun sameDraftReferenceInAnotherOrganisationCannotLeakAcrossTenant() {
        mvc.perform(save(0)).andExpect(status().isOk)
        mvc.perform(save(0, user = "other", url = "/api/v1/organizations/org-other/product-drafts")).andExpect(status().isOk)
        mvc.perform(get(path).with(jwt().jwt { it.subject("owner") })).andExpect(jsonPath("$.drafts.length()").value(1)).andExpect(jsonPath("$.drafts[0].organizationId").value("org-s"))
        mvc.perform(get(path).with(jwt().jwt { it.subject("other") })).andExpect(status().isForbidden)
        mvc.perform(save(1, user = "other")).andExpect(status().isForbidden)
        mvc.perform(save(1, user = "sales")).andExpect(status().isForbidden)
    }

    @Test
    fun draftOnboardingAndRevokedMembershipCannotPrepareProducts() {
        mvc.perform(save(0, user = "pending", url = "/api/v1/organizations/org-pending/product-drafts")).andExpect(status().isConflict)
        mvc.perform(save(0)).andExpect(status().isOk)
        jdbc.update("UPDATE organization_membership SET active = FALSE WHERE user_id = 'owner' AND organization_id = 'org-s'")
        mvc.perform(archive(1)).andExpect(status().isForbidden)
        mvc.perform(get(path).with(jwt().jwt { it.subject("owner") })).andExpect(status().isForbidden)
    }

    @Test
    fun invalidQuantitiesPriceAndStateInjectionAreRejected() {
        val invalid = listOf(body(0).replace("\"minimumOrderQuantity\":100", "\"minimumOrderQuantity\":0"), body(0).replace("12.50", "0.00"), body(0).replace("USD", "UGX"), body(0).dropLast(1) + ",\"publicationStatus\":\"PUBLIC\"}")
        for (payload in invalid) mvc.perform(put("$path/$id").contentType(MediaType.APPLICATION_JSON).content(payload).with(jwt().jwt { it.subject("owner") })).andExpect(status().isBadRequest)
        assertEquals(0, jdbc.queryForObject("SELECT COUNT(*) FROM proof_product_draft", Int::class.java) ?: -1)
    }

    @Test
    fun anonymousAndPublicationCommandsRemainDenied() {
        mvc.perform(get(path)).andExpect(status().isUnauthorized)
        mvc.perform(put("$path/$id").contentType(MediaType.APPLICATION_JSON).content(body(0))).andExpect(status().isUnauthorized)
        mvc.perform(post("$path/$id/publish").with(jwt().jwt { it.subject("owner") })).andExpect(status().isForbidden)
        mvc.perform(save(0)).andExpect(status().isOk)
        mvc.perform(get("/api/v1/public/suppliers")).andExpect(status().isOk).andExpect(jsonPath("$.length()").value(3))
    }

    @Test
    fun auditInsertFailureRollsBackDraftEdit() {
        mvc.perform(save(0)).andExpect(status().isOk)
        jdbc.update("INSERT INTO proof_product_draft_event (organization_id, draft_id, draft_version, actor_id, event_type, occurred_at) VALUES ('org-s', ?, 2, 'fixture', 'DRAFT_SAVED', 'fixture')", id)
        val fields = mapOf("expectedVersion" to 1, "name" to "Synthetic changed", "description" to "Sample", "originCountry" to "CN", "minimumOrderQuantity" to 100, "unit" to "BOX", "leadTimeDays" to 14, "indicativePrice" to "12.50", "currency" to "USD")
        assertThrows(DataIntegrityViolationException::class.java) { service.save("owner", "org-s", id, fields) }
        assertEquals(1, jdbc.queryForObject("SELECT version FROM proof_product_draft WHERE organization_id = 'org-s' AND draft_id = ?", Int::class.java, id) ?: -1)
        assertEquals("Synthetic packaging", jdbc.queryForObject("SELECT name FROM proof_product_draft WHERE organization_id = 'org-s' AND draft_id = ?", String::class.java, id))
    }
}
