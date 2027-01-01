package ug.co.tradeshift.api.records

import org.springframework.http.HttpStatus
import org.springframework.stereotype.Service
import org.springframework.web.server.ResponseStatusException

@Service
class RecordService(
    private val memberships: MembershipRepository,
    private val records: OrganizationRecordRepository
) {
    fun readRecord(userId: String, organizationId: String, recordId: String): RecordResponse {
        if (!memberships.hasActiveMembership(userId, organizationId)) {
            throw ResponseStatusException(HttpStatus.FORBIDDEN, "Active organisation membership required")
        }

        return records.findByIdAndOrganization(recordId, organizationId)
            ?: throw ResponseStatusException(HttpStatus.NOT_FOUND, "Record not found")
    }
}
