package ug.co.tradeshift.api.records

import org.junit.jupiter.api.BeforeEach
import org.junit.jupiter.api.Test
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc
import org.springframework.boot.test.context.SpringBootTest
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt
import org.springframework.test.web.servlet.MockMvc
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.status

@SpringBootTest
@AutoConfigureMockMvc
class RecordAuthorizationIntegrationTest @Autowired constructor(
    private val mvc: MockMvc,
    private val jdbc: JdbcTemplate
) {
    @BeforeEach
    fun resetSyntheticData() {
        jdbc.update("DELETE FROM organization_record")
        jdbc.update("DELETE FROM organization_membership")
        jdbc.update(
            "INSERT INTO organization_membership (user_id, organization_id, role, active) VALUES (?, ?, ?, ?)",
            "alice", "org-a", "BUYER_OWNER", true
        )
        jdbc.update(
            "INSERT INTO organization_membership (user_id, organization_id, role, active) VALUES (?, ?, ?, ?)",
            "alice", "org-b", "SUPPLIER_MEMBER", true
        )
        jdbc.update(
            "INSERT INTO organization_record (id, organization_id, title, classification) VALUES (?, ?, ?, ?)",
            "record-a", "org-a", "Synthetic sourcing request", "ORGANISATION_CONFIDENTIAL"
        )
    }

    @Test
    fun memberCanReadInScopeRecord() {
        mvc.perform(get("/api/v1/organizations/org-a/records/record-a")
            .with(jwt().jwt { it.subject("alice") }))
        .andExpect(status().isOk)
        .andExpect(jsonPath("$.id").value("record-a"))
        .andExpect(jsonPath("$.organizationId").value("org-a"))
    }

    @Test
    fun authenticatedNonMemberIsDenied() {
        mvc.perform(get("/api/v1/organizations/org-a/records/record-a")
            .with(jwt().jwt { it.subject("mallory") }))
        .andExpect(status().isForbidden)
    }

    @Test
    fun memberCannotReadForeignOrganisationRecord() {
        mvc.perform(get("/api/v1/organizations/org-b/records/record-a")
            .with(jwt().jwt { it.subject("alice") }))
        .andExpect(status().isNotFound)
    }

    @Test
    fun inactiveMembershipCannotReadOrganisationRecord() {
        jdbc.update(
            "UPDATE organization_membership SET active = FALSE WHERE user_id = ? AND organization_id = ?",
            "alice", "org-a"
        )
        mvc.perform(get("/api/v1/organizations/org-a/records/record-a")
            .with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isForbidden)
    }

    @Test
    fun sameRecordIdRemainsScopedToSelectedOrganisation() {
        jdbc.update(
            "INSERT INTO organization_record (id, organization_id, title, classification) VALUES (?, ?, ?, ?)",
            "record-a", "org-b", "Synthetic supplier record", "ORGANISATION_CONFIDENTIAL"
        )
        mvc.perform(get("/api/v1/organizations/org-b/records/record-a")
            .with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isOk)
            .andExpect(jsonPath("$.organizationId").value("org-b"))
            .andExpect(jsonPath("$.title").value("Synthetic supplier record"))
    }

    @Test
    fun anonymousRequestIsRejected() {
        mvc.perform(get("/api/v1/organizations/org-a/records/record-a"))
            .andExpect(status().isUnauthorized)
    }
}
