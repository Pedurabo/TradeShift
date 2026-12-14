package ug.co.tradeshift.api.records

import org.springframework.security.core.annotation.AuthenticationPrincipal
import org.springframework.security.oauth2.jwt.Jwt
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.PathVariable
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.RestController

@RestController
@RequestMapping("/api/v1/organizations/{organizationId}/records")
class RecordController(private val service: RecordService) {
    @GetMapping("/{recordId}")
    fun getRecord(
        @AuthenticationPrincipal jwt: Jwt,
        @PathVariable organizationId: String,
        @PathVariable recordId: String
    ): RecordResponse = service.readRecord(jwt.subject, organizationId, recordId)
}
