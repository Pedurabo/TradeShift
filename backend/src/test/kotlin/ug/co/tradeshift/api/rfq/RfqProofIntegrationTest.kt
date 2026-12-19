package ug.co.tradeshift.api.rfq

import org.junit.jupiter.api.BeforeEach
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertThrows
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.boot.test.context.SpringBootTest
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc
import org.springframework.http.HttpStatus
import org.springframework.http.MediaType
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt
import org.springframework.test.web.servlet.MockMvc
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.*
import org.springframework.web.server.ResponseStatusException
import java.time.Instant
import java.time.temporal.ChronoUnit

@SpringBootTest(properties = ["tradeshift.proof.rfq.enabled=true", "tradeshift.proof.rfq-messaging.enabled=true"])
@AutoConfigureMockMvc
class RfqProofIntegrationTest @Autowired constructor(private val mvc: MockMvc, private val jdbc: JdbcTemplate) {
    private val id = "01234567-89ab-4cde-8f01-23456789abcd"
    private val buyerPath = "/api/v1/organizations/org-b/rfq-rehearsals"
    private fun supplierPath(org: String) = "/api/v1/organizations/$org/rfq-rehearsals"
    private fun deadline() = Instant.now().plus(2, ChronoUnit.DAYS).toString()
    private fun draft(version: Int, deadline: String = deadline()) = """{"expectedVersion":$version,"title":"Synthetic carton request","category":"PACKAGING_OFFICE_SUPPLIES","specification":"Sample carton","quantity":100,"unit":"BOX","deadline":"$deadline"}"""
    private fun save(version: Int) = put("$buyerPath/$id").contentType(MediaType.APPLICATION_JSON).content(draft(version)).with(jwt().jwt { it.subject("buyer") })
    private fun issue(version: Int, invitees: String = "\"org-s1\",\"org-s2\"") = post("$buyerPath/$id/issue").contentType(MediaType.APPLICATION_JSON).content("""{"expectedVersion":$version,"invitees":[$invitees]}""").with(jwt().jwt { it.subject("buyer") })
    private fun quote(org: String, user: String, version: Int, price: String = "12.50", rfqVersion: Int = 2) = post("${supplierPath(org)}/$id/quote").contentType(MediaType.APPLICATION_JSON).content("""{"buyerOrganizationId":"org-b","expectedRfqVersion":$rfqVersion,"expectedQuoteVersion":$version,"currency":"USD","unitPrice":"$price","leadTimeDays":7,"validityUntil":"${deadline()}","terms":"Synthetic terms"}""").with(jwt().jwt { it.subject(user) })
    private fun createAndIssue() { mvc.perform(save(0)).andExpect(status().isOk); mvc.perform(issue(1)).andExpect(status().isOk) }
    @BeforeEach fun seed() {
        jdbc.update("DELETE FROM proof_rfq_message"); jdbc.update("DELETE FROM proof_rfq_event"); jdbc.update("DELETE FROM proof_rfq_quote"); jdbc.update("DELETE FROM proof_rfq_invitation"); jdbc.update("DELETE FROM proof_rfq"); jdbc.update("DELETE FROM proof_rfq_fixture_supplier")
        jdbc.update("DELETE FROM organization_record"); jdbc.update("DELETE FROM organization_membership")
        for ((user, org, role) in listOf(Triple("buyer", "org-b", "BUYER_OWNER"), Triple("buyer2", "org-b2", "BUYER_OWNER"), Triple("supplier1", "org-s1", "SUPPLIER_OWNER"), Triple("supplier2", "org-s2", "SUPPLIER_OWNER"), Triple("supplier3", "org-s3", "SUPPLIER_OWNER"))) jdbc.update("INSERT INTO organization_membership (user_id, organization_id, role, active) VALUES (?, ?, ?, TRUE)", user, org, role)
        for (org in listOf("org-s1", "org-s2", "org-s3")) jdbc.update("INSERT INTO proof_rfq_fixture_supplier (supplier_org, category, active) VALUES (?, 'PACKAGING_OFFICE_SUPPLIES', TRUE)", org)
    }
    @Test fun disabledByDefaultRejectsOwner() { assertEquals(HttpStatus.NOT_FOUND, assertThrows(ResponseStatusException::class.java) { RfqProofService(jdbc, false).list("buyer", "org-b") }.statusCode) }
    @Test fun draftHiddenAndIssuedVersionImmutable() {
        mvc.perform(save(0)).andExpect(jsonPath("$.status").value("DRAFT"))
        mvc.perform(get(supplierPath("org-s1")).with(jwt().jwt { it.subject("supplier1") })).andExpect(jsonPath("$.rfqs.length()").value(0))
        mvc.perform(issue(1)).andExpect(status().isOk).andExpect(jsonPath("$.version").value(2)).andExpect(jsonPath("$.status").value("ISSUED"))
        mvc.perform(save(2)).andExpect(status().isConflict); mvc.perform(issue(1)).andExpect(status().isConflict)
        assertEquals(2, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_invitation", Int::class.java) ?: -1)
    }
    @Test fun fixtureOnlyInviteAndAtomicRejection() {
        mvc.perform(save(0)).andExpect(status().isOk)
        mvc.perform(issue(1, "\"org-s1\",\"org-unknown\"")).andExpect(status().isForbidden)
        assertEquals(0, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_invitation", Int::class.java) ?: -1)
        assertEquals("DRAFT", jdbc.queryForObject("SELECT status FROM proof_rfq", String::class.java))
    }
    @Test fun inviteesSeeOnlyOwnQuoteHistoryWhileBuyerSeesBoth() {
        createAndIssue(); mvc.perform(quote("org-s1", "supplier1", 0)).andExpect(status().isOk); mvc.perform(quote("org-s2", "supplier2", 0, "11.25")).andExpect(status().isOk); mvc.perform(quote("org-s1", "supplier1", 1, "12.00")).andExpect(status().isOk)
        mvc.perform(get(supplierPath("org-s1")).with(jwt().jwt { it.subject("supplier1") })).andExpect(jsonPath("$.rfqs[0].invitees.length()").value(0)).andExpect(jsonPath("$.fixtureSuppliers.length()").value(0)).andExpect(jsonPath("$.rfqs[0].quotes.length()").value(2)).andExpect(jsonPath("$.rfqs[0].quotes[0].supplierOrganizationId").value("org-s1")).andExpect(jsonPath("$.rfqs[0].quotes[0].unitPrice").value("12.50"))
        mvc.perform(get(buyerPath).with(jwt().jwt { it.subject("buyer") })).andExpect(jsonPath("$.rfqs[0].quotes.length()").value(3)).andExpect(jsonPath("$.rfqs[0].invitees.length()").value(2))
    }
    @Test fun uninvitedSupplierAndForeignBuyerCannotAccess() {
        createAndIssue(); mvc.perform(quote("org-s3", "supplier3", 0)).andExpect(status().isForbidden)
        mvc.perform(get(supplierPath("org-s3")).with(jwt().jwt { it.subject("supplier3") })).andExpect(jsonPath("$.rfqs.length()").value(0))
        mvc.perform(get(buyerPath).with(jwt().jwt { it.subject("buyer2") })).andExpect(status().isForbidden)
        mvc.perform(get("/api/v1/organizations/org-b2/rfq-rehearsals").with(jwt().jwt { it.subject("buyer2") })).andExpect(jsonPath("$.rfqs.length()").value(0))
    }
    @Test fun expiredDeadlineRevokedFixtureAndStaleVersionRejectQuotes() {
        createAndIssue(); mvc.perform(quote("org-s1", "supplier1", 0, rfqVersion = 1)).andExpect(status().isForbidden)
        jdbc.update("UPDATE proof_rfq_fixture_supplier SET active = FALSE WHERE supplier_org = 'org-s2'")
        mvc.perform(quote("org-s2", "supplier2", 0)).andExpect(status().isForbidden)
        mvc.perform(get(supplierPath("org-s2")).with(jwt().jwt { it.subject("supplier2") })).andExpect(jsonPath("$.rfqs.length()").value(0))
        jdbc.update("UPDATE proof_rfq SET deadline = ?", Instant.now().minusSeconds(60).toString())
        mvc.perform(quote("org-s1", "supplier1", 0)).andExpect(status().isConflict)
    }
    @Test fun duplicateQuoteVersionsAndInjectedPublicStateAreRejected() {
        createAndIssue(); mvc.perform(quote("org-s1", "supplier1", 0)).andExpect(status().isOk); mvc.perform(quote("org-s1", "supplier1", 0)).andExpect(status().isConflict)
        mvc.perform(quote("org-s1", "supplier1", 1, "0.00")).andExpect(status().isBadRequest)
        assertEquals(1, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_quote", Int::class.java) ?: -1)
        assertEquals(3, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_event", Int::class.java) ?: -1)
    }
    @Test fun anonymousAndAwardCommandsDenied() {
        mvc.perform(get(buyerPath)).andExpect(status().isUnauthorized)
        mvc.perform(post("$buyerPath/$id/award").with(jwt().jwt { it.subject("buyer") })).andExpect(status().isForbidden)
    }

    private val msg1 = "10000000-0000-4000-8000-000000000001"
    private val msg2 = "10000000-0000-4000-8000-000000000002"
    private fun thread(org: String, user: String, supplier: String, buyer: String = "org-b", version: Int = 2) =
        get("${supplierPath(org)}/$id/messages").param("buyerOrganizationId", buyer).param("supplierOrganizationId", supplier)
            .param("expectedRfqVersion", version.toString()).with(jwt().jwt { it.subject(user) })
    private fun message(org: String, user: String, supplier: String, mid: String = msg1, text: String = "Synthetic carton clarification", buyer: String = "org-b", version: Int = 2, extra: String = "") =
        post("${supplierPath(org)}/$id/messages").contentType(MediaType.APPLICATION_JSON)
            .content("""{"buyerOrganizationId":"$buyer","supplierOrganizationId":"$supplier","expectedRfqVersion":$version,"messageId":"$mid","body":"$text"$extra}""")
            .with(jwt().jwt { it.subject(user) })

    @Test fun messagingDisabledWithEitherFlag() {
        assertEquals(HttpStatus.NOT_FOUND, assertThrows(ResponseStatusException::class.java) { RfqProofService(jdbc, true).messages("buyer", "org-b", "org-b", id, "org-s1", 2) }.statusCode)
        assertEquals(HttpStatus.NOT_FOUND, assertThrows(ResponseStatusException::class.java) { RfqProofService(jdbc, false, true).messages("buyer", "org-b", "org-b", id, "org-s1", 2) }.statusCode)
    }
    @Test fun twoPartyClarificationsHaveOrderedPrivateHistory() {
        createAndIssue()
        mvc.perform(thread("org-b", "buyer", "org-s1")).andExpect(status().isOk).andExpect(jsonPath("$.messages.length()").value(0))
        mvc.perform(message("org-b", "buyer", "org-s1")).andExpect(status().isOk).andExpect(header().string("Cache-Control", org.hamcrest.Matchers.containsString("no-store")))
            .andExpect(jsonPath("$.messages[0].senderOrganizationId").value("org-b")).andExpect(jsonPath("$.messages[0].actorId").doesNotExist())
        mvc.perform(message("org-s1", "supplier1", "org-s1", msg2, "Synthetic supplier response"))
            .andExpect(status().isOk).andExpect(jsonPath("$.messages.length()").value(2)).andExpect(jsonPath("$.messages[1].sequence").value(2)).andExpect(jsonPath("$.messages[1].senderOrganizationId").value("org-s1"))
        mvc.perform(thread("org-b", "buyer", "org-s2")).andExpect(status().isOk).andExpect(jsonPath("$.messages.length()").value(0))
        mvc.perform(thread("org-s2", "supplier2", "org-s2")).andExpect(status().isOk).andExpect(jsonPath("$.messages.length()").value(0))
        mvc.perform(thread("org-s1", "supplier1", "org-s2")).andExpect(status().isForbidden)
        mvc.perform(thread("org-s1", "supplier1", "org-s1")).andExpect(status().isOk).andExpect(jsonPath("$.messages[0].body").value("Synthetic carton clarification"))
        assertEquals("buyer", jdbc.queryForObject("SELECT actor_id FROM proof_rfq_message WHERE message_id = ?", String::class.java, msg1))
    }
    @Test fun draftForeignBuyerUninvitedAndAnonymousDenied() {
        mvc.perform(save(0)).andExpect(status().isOk)
        mvc.perform(thread("org-b", "buyer", "org-s1", version = 1)).andExpect(status().isForbidden)
        mvc.perform(issue(1)).andExpect(status().isOk)
        mvc.perform(thread("org-b2", "buyer2", "org-s1")).andExpect(status().isForbidden)
        mvc.perform(thread("org-s3", "supplier3", "org-s3")).andExpect(status().isForbidden)
        mvc.perform(thread("org-b", "buyer2", "org-s1")).andExpect(status().isForbidden)
        mvc.perform(get("$buyerPath/$id/messages").param("buyerOrganizationId", "org-b").param("supplierOrganizationId", "org-s1").param("expectedRfqVersion", "2")).andExpect(status().isUnauthorized)
        assertEquals(0, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_message", Int::class.java) ?: -1)
    }
    @Test fun duplicateReplayIsIdempotentAndConflictingPayloadDenied() {
        createAndIssue()
        mvc.perform(message("org-b", "buyer", "org-s1")).andExpect(status().isOk)
        mvc.perform(message("org-b", "buyer", "org-s1")).andExpect(status().isOk).andExpect(jsonPath("$.messages.length()").value(1))
        mvc.perform(message("org-b", "buyer", "org-s1", text = "Synthetic different text")).andExpect(status().isConflict)
        mvc.perform(message("org-s1", "supplier1", "org-s1")).andExpect(status().isConflict)
        assertEquals(1, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_message", Int::class.java) ?: -1)
    }
    @Test fun expiredWindowReadOnlyAndRevokedFixtureFailsClosed() {
        createAndIssue()
        mvc.perform(message("org-b", "buyer", "org-s1")).andExpect(status().isOk)
        jdbc.update("UPDATE proof_rfq SET deadline = ?", Instant.now().minusSeconds(60).toString())
        mvc.perform(thread("org-s1", "supplier1", "org-s1")).andExpect(status().isOk).andExpect(jsonPath("$.canSend").value(false)).andExpect(jsonPath("$.messages.length()").value(1))
        mvc.perform(message("org-s1", "supplier1", "org-s1", msg2)).andExpect(status().isConflict)
        jdbc.update("UPDATE proof_rfq_fixture_supplier SET active = FALSE WHERE supplier_org = 'org-s1'")
        mvc.perform(thread("org-b", "buyer", "org-s1")).andExpect(status().isForbidden)
        mvc.perform(message("org-b", "buyer", "org-s1")).andExpect(status().isForbidden)
        assertEquals(1, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_message", Int::class.java) ?: -1)
    }
    @Test fun staleVersionRevokedMemberAndInjectedActorAreDenied() {
        createAndIssue()
        mvc.perform(message("org-b", "buyer", "org-s1", version = 1)).andExpect(status().isForbidden)
        mvc.perform(message("org-b", "buyer", "org-s1", extra = ",\"senderOrganizationId\":\"org-s1\"")).andExpect(status().isBadRequest)
        mvc.perform(message("org-b", "buyer", "org-s1", text = "Real content")).andExpect(status().isBadRequest)
        jdbc.update("UPDATE organization_membership SET active = FALSE WHERE user_id = 'buyer'")
        mvc.perform(thread("org-b", "buyer", "org-s1")).andExpect(status().isForbidden)
        assertEquals(0, jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_message", Int::class.java) ?: -1)
    }
    @Test fun fullConversationIsReadOnly() {
        createAndIssue()
        for (i in 1..50) jdbc.update("INSERT INTO proof_rfq_message (buyer_org, rfq_id, supplier_org, rfq_version, message_id, sequence_number, sender_org, actor_id, message_body, sent_at) VALUES (?, ?, ?, 2, ?, ?, ?, ?, ?, ?)", "org-b", id, "org-s1", java.util.UUID.randomUUID().toString(), i, "org-b", "buyer", "Synthetic fixture", Instant.now().toString())
        mvc.perform(thread("org-b", "buyer", "org-s1")).andExpect(status().isOk).andExpect(jsonPath("$.canSend").value(false)).andExpect(jsonPath("$.messages.length()").value(50))
        mvc.perform(message("org-b", "buyer", "org-s1")).andExpect(status().isConflict)
    }
}
