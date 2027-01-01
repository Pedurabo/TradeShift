package ug.co.tradeshift.api.organizations

import org.junit.jupiter.api.BeforeEach
import org.junit.jupiter.api.Test
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc
import org.springframework.boot.test.context.SpringBootTest
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt
import org.springframework.test.web.servlet.MockMvc
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.header
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.status

@SpringBootTest
@AutoConfigureMockMvc
class BusinessHubIntegrationTest @Autowired constructor(
    private val mvc: MockMvc,
    private val jdbc: JdbcTemplate
) {
    @BeforeEach
    fun seed() {
        jdbc.update("DELETE FROM organization_record")
        jdbc.update("DELETE FROM organization_membership")
        membership("alice", "org-a", "BUYER_OWNER", true)
        membership("alice", "org-b", "SUPPLIER_MEMBER", true)
        membership("alice", "org-disabled", "BUYER_MEMBER", false)
        membership("bob", "org-c", "BUYER_OWNER", true)
        record("shared-id", "org-a", "Synthetic buyer record")
        record("shared-id", "org-b", "Synthetic supplier record")
        record("secret", "org-c", "Another organisation record")
        record("inactive", "org-disabled", "Inactive organisation record")
    }

    private fun membership(user: String, org: String, role: String, active: Boolean) {
        jdbc.update("INSERT INTO organization_membership (user_id, organization_id, role, active) VALUES (?, ?, ?, ?)", user, org, role, active)
    }

    private fun record(id: String, org: String, title: String) {
        jdbc.update("INSERT INTO organization_record (id, organization_id, title, classification) VALUES (?, ?, ?, ?)", id, org, title, "ORGANISATION_CONFIDENTIAL")
    }

    @Test
    fun onlyOwnActiveMembershipsAreListed() {
        mvc.perform(get("/api/v1/me/organizations").param("userId", "bob").with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isOk)
            .andExpect(jsonPath("$.length()").value(2))
            .andExpect(jsonPath("$[0].organizationId").value("org-a"))
            .andExpect(jsonPath("$[0].role").value("BUYER_OWNER"))
            .andExpect(jsonPath("$[1].organizationId").value("org-b"))
            .andExpect(jsonPath("$[1].role").value("SUPPLIER_MEMBER"))
    }

    @Test
    fun noMembershipReturnsEmptyList() {
        mvc.perform(get("/api/v1/me/organizations").with(jwt().jwt { it.subject("nobody") }))
            .andExpect(status().isOk).andExpect(jsonPath("$.length()").value(0))
    }

    @Test
    fun selectedOrganisationDoesNotLeakAnotherTenantsRecords() {
        mvc.perform(get("/api/v1/organizations/org-b/workspace").with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isOk)
            .andExpect(jsonPath("$.organizationId").value("org-b"))
            .andExpect(jsonPath("$.role").value("SUPPLIER_MEMBER"))
            .andExpect(jsonPath("$.records.length()").value(1))
            .andExpect(jsonPath("$.records[0].id").value("shared-id"))
            .andExpect(jsonPath("$.records[0].organizationId").value("org-b"))
            .andExpect(jsonPath("$.records[0].title").value("Synthetic supplier record"))
    }

    @Test
    fun nonmemberAndInactiveMemberAreDeniedWithoutRecordDisclosure() {
        for (org in listOf("org-c", "org-disabled", "org-unknown")) {
            mvc.perform(get("/api/v1/organizations/$org/workspace").with(jwt().jwt { it.subject("alice") }))
                .andExpect(status().isForbidden)
        }
    }

    @Test
    fun revokedMembershipIsDeniedEvenAfterDiscovery() {
        mvc.perform(get("/api/v1/me/organizations").with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isOk)
        jdbc.update("UPDATE organization_membership SET active = FALSE WHERE user_id = ? AND organization_id = ?", "alice", "org-a")
        mvc.perform(get("/api/v1/organizations/org-a/workspace").with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isForbidden)
    }

    @Test
    fun emptyAuthorisedWorkspaceReturnsNoRecords() {
        membership("alice", "org-empty", "BUYER_MEMBER", true)
        mvc.perform(get("/api/v1/organizations/org-empty/workspace").with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isOk).andExpect(jsonPath("$.records.length()").value(0))
    }

    @Test
    fun anonymousCannotReadEitherProtectedEndpoint() {
        mvc.perform(get("/api/v1/me/organizations")).andExpect(status().isUnauthorized)
        mvc.perform(get("/api/v1/organizations/org-a/workspace")).andExpect(status().isUnauthorized)
    }

    @Test
    fun protectedResponsesAreNotCacheable() {
        mvc.perform(get("/api/v1/me/organizations").with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isOk).andExpect(header().string("Cache-Control", org.hamcrest.Matchers.containsString("no-store")))
        mvc.perform(get("/api/v1/organizations/org-a/workspace").with(jwt().jwt { it.subject("alice") }))
            .andExpect(status().isOk).andExpect(header().string("Cache-Control", org.hamcrest.Matchers.containsString("no-store")))
    }
}
