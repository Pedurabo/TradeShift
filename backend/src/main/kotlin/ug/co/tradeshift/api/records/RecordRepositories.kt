package ug.co.tradeshift.api.records

import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.stereotype.Repository

@Repository
class MembershipRepository(private val jdbc: JdbcTemplate) {
    fun hasActiveMembership(userId: String, organizationId: String): Boolean =
        jdbc.queryForObject(
            """
            SELECT COUNT(*) > 0
            FROM organization_membership
            WHERE user_id = ? AND organization_id = ? AND active = TRUE
            """.trimIndent(),
            Boolean::class.java,
            userId,
            organizationId
        ) ?: false
}

@Repository
class OrganizationRecordRepository(private val jdbc: JdbcTemplate) {
    fun findByIdAndOrganization(recordId: String, organizationId: String): RecordResponse? =
        jdbc.query(
            """
            SELECT id, organization_id, title, classification
            FROM organization_record
            WHERE id = ? AND organization_id = ?
            """.trimIndent(),
            { rs, _ ->
                RecordResponse(
                    id = rs.getString("id"),
                    organizationId = rs.getString("organization_id"),
                    title = rs.getString("title"),
                    classification = rs.getString("classification")
                )
            },
            recordId,
            organizationId
        ).firstOrNull()
}
