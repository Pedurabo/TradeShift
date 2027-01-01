package ug.co.tradeshift.api.organizations

import org.springframework.http.CacheControl
import org.springframework.http.HttpStatus
import org.springframework.http.ResponseEntity
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.security.core.annotation.AuthenticationPrincipal
import org.springframework.security.oauth2.jwt.Jwt
import org.springframework.stereotype.Repository
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.PathVariable
import org.springframework.web.bind.annotation.RestController
import org.springframework.web.server.ResponseStatusException
import ug.co.tradeshift.api.records.RecordResponse

data class OrganizationMembershipResponse(val organizationId: String, val role: String)

data class OrganizationWorkspaceResponse(
    val organizationId: String,
    val role: String,
    val records: List<RecordResponse>
)

@Repository
class BusinessHubRepository(private val jdbc: JdbcTemplate) {
    fun activeMemberships(userId: String): List<OrganizationMembershipResponse> = jdbc.query(
        """
        SELECT organization_id, role
        FROM organization_membership
        WHERE user_id = ? AND active = TRUE
        ORDER BY organization_id
        """.trimIndent(),
        { rs, _ -> OrganizationMembershipResponse(rs.getString("organization_id"), rs.getString("role")) },
        userId
    )

    // A single membership-scoped query avoids a separate authorization/read window.
    // The left join preserves an authorized organisation with no records.
    fun workspace(userId: String, organizationId: String): OrganizationWorkspaceResponse? {
        val rows = jdbc.query(
            """
            SELECT m.organization_id, m.role, r.id AS record_id, r.title, r.classification
            FROM organization_membership m
            LEFT JOIN organization_record r ON r.organization_id = m.organization_id
            WHERE m.user_id = ? AND m.organization_id = ? AND m.active = TRUE
            ORDER BY r.id
            """.trimIndent(),
            { rs, _ ->
                val id = rs.getString("record_id")
                val record = if (id == null) null else RecordResponse(
                    id, rs.getString("organization_id"), rs.getString("title"), rs.getString("classification")
                )
                WorkspaceRow(rs.getString("role"), record)
            },
            userId, organizationId
        )
        val first = rows.firstOrNull() ?: return null
        return OrganizationWorkspaceResponse(organizationId, first.role, rows.mapNotNull { it.record })
    }

    private data class WorkspaceRow(val role: String, val record: RecordResponse?)
}

@RestController
class BusinessHubController(private val repository: BusinessHubRepository) {
    @GetMapping("/api/v1/me/organizations")
    fun memberships(@AuthenticationPrincipal jwt: Jwt): ResponseEntity<List<OrganizationMembershipResponse>> =
        ResponseEntity.ok().cacheControl(CacheControl.noStore().cachePrivate())
            .body(repository.activeMemberships(subject(jwt)))

    @GetMapping("/api/v1/organizations/{organizationId}/workspace")
    fun workspace(
        @AuthenticationPrincipal jwt: Jwt,
        @PathVariable organizationId: String
    ): ResponseEntity<OrganizationWorkspaceResponse> {
        if (!Regex("[A-Za-z0-9_-]{1,120}").matches(organizationId)) {
            throw ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid organisation reference")
        }
        val workspace = repository.workspace(subject(jwt), organizationId)
            ?: throw ResponseStatusException(HttpStatus.FORBIDDEN, "Active organisation membership required")
        return ResponseEntity.ok().cacheControl(CacheControl.noStore().cachePrivate()).body(workspace)
    }

    private fun subject(jwt: Jwt): String = jwt.subject?.takeIf { it.isNotBlank() }
        ?: throw ResponseStatusException(HttpStatus.UNAUTHORIZED, "Authenticated subject required")
}
