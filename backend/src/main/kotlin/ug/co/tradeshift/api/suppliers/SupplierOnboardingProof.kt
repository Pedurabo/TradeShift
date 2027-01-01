package ug.co.tradeshift.api.suppliers

import org.springframework.beans.factory.annotation.Value
import org.springframework.dao.DuplicateKeyException
import org.springframework.http.CacheControl
import org.springframework.http.HttpStatus
import org.springframework.http.ResponseEntity
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.security.core.annotation.AuthenticationPrincipal
import org.springframework.security.oauth2.jwt.Jwt
import org.springframework.stereotype.Service
import org.springframework.transaction.annotation.Transactional
import org.springframework.web.bind.annotation.*
import org.springframework.web.server.ResponseStatusException
import java.time.Instant

// Private synthetic proof; deliberately disconnected from the public supplier catalogue.
data class SupplierApplicationProof(
    val organizationId: String,
    val displayName: String,
    val countryCode: String,
    val supplierType: String,
    val proposedCategory: String,
    val status: String,
    val version: Int,
    val updatedAt: String,
    val evidenceStatus: String = "NOT_ASSESSED",
    val publicationStatus: String = "PRIVATE"
)

data class SupplierOnboardingContext(val organizationId: String, val application: SupplierApplicationProof?)

private data class DraftInput(val expectedVersion: Int, val displayName: String, val countryCode: String, val supplierType: String, val proposedCategory: String)

@Service
class SupplierOnboardingProofService(
    private val jdbc: JdbcTemplate,
    @Value("\${tradeshift.proof.supplier-onboarding.enabled:false}") private val enabled: Boolean
) {
    private val supplierTypes = setOf("MANUFACTURER", "TRADING_COMPANY", "WHOLESALER", "DISTRIBUTOR", "EXPORTER")
    private val categories = setOf("HOUSEHOLD_GENERAL_USE", "PACKAGING_OFFICE_SUPPLIES")

    private fun authorize(userId: String, organizationId: String) {
        if (!enabled) throw ResponseStatusException(HttpStatus.NOT_FOUND, "Synthetic onboarding proof disabled")
        if (userId.isBlank() || userId.length > 120) throw ResponseStatusException(HttpStatus.UNAUTHORIZED, "Authenticated subject required")
        if (!Regex("[A-Za-z0-9_-]{1,120}").matches(organizationId)) throw ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid organisation reference")
        // Lock the membership row for commands and reads, so a concurrent revocation
        // cannot intervene between the scope decision, write, and audit insertion.
        val roles = jdbc.query(
            "SELECT role FROM organization_membership WHERE user_id = ? AND organization_id = ? AND active = TRUE FOR UPDATE",
            { rs, _ -> rs.getString("role") }, userId, organizationId
        )
        if (roles.singleOrNull() != "SUPPLIER_OWNER") throw ResponseStatusException(HttpStatus.FORBIDDEN, "Active supplier-owner membership required")
    }

    private fun find(organizationId: String): SupplierApplicationProof? = jdbc.query(
        "SELECT organization_id, display_name, country_code, supplier_type, proposed_category, status, version, updated_at FROM proof_supplier_application WHERE organization_id = ?",
        { rs, _ -> SupplierApplicationProof(rs.getString("organization_id"), rs.getString("display_name"), rs.getString("country_code"), rs.getString("supplier_type"), rs.getString("proposed_category"), rs.getString("status"), rs.getInt("version"), rs.getString("updated_at")) },
        organizationId
    ).firstOrNull()

    @Transactional
    fun read(userId: String, organizationId: String): SupplierOnboardingContext {
        authorize(userId, organizationId)
        return SupplierOnboardingContext(organizationId, find(organizationId))
    }

    @Transactional
    fun saveDraft(userId: String, organizationId: String, body: Map<String, Any?>): SupplierOnboardingContext {
        authorize(userId, organizationId)
        val input = draftInput(body)
        val now = Instant.now().toString()
        val next = input.expectedVersion + 1
        val count = if (input.expectedVersion == 0) {
            // A single application per organisation; the unique key also protects
            // concurrent creation from different owner accounts.
            try { jdbc.update("""
                INSERT INTO proof_supplier_application (organization_id, display_name, country_code, supplier_type, proposed_category, status, version, updated_at)
                SELECT ?, ?, ?, ?, ?, 'DRAFT', ?, ? WHERE NOT EXISTS (SELECT 1 FROM proof_supplier_application WHERE organization_id = ?)
                """.trimIndent(), organizationId, input.displayName, input.countryCode, input.supplierType, input.proposedCategory, next, now, organizationId) }
            catch (_: DuplicateKeyException) { conflict() }
        } else {
            jdbc.update("""
                UPDATE proof_supplier_application SET display_name = ?, country_code = ?, supplier_type = ?, proposed_category = ?, version = ?, updated_at = ?
                WHERE organization_id = ? AND status = 'DRAFT' AND version = ?
                """.trimIndent(), input.displayName, input.countryCode, input.supplierType, input.proposedCategory, next, now, organizationId, input.expectedVersion)
        }
        if (count != 1) conflict()
        audit(organizationId, userId, next, "DRAFT_SAVED", now)
        return SupplierOnboardingContext(organizationId, find(organizationId) ?: error("Missing saved application"))
    }

    @Transactional
    fun submit(userId: String, organizationId: String, body: Map<String, Any?>): SupplierOnboardingContext {
        authorize(userId, organizationId)
        if (body.keys != setOf("expectedVersion")) invalid("Invalid submission fields")
        val version = version(body["expectedVersion"])
        if (version == 0) conflict()
        val now = Instant.now().toString()
        val count = jdbc.update("UPDATE proof_supplier_application SET status = 'SUBMITTED_PENDING', version = ?, updated_at = ? WHERE organization_id = ? AND status = 'DRAFT' AND version = ?",
            version + 1, now, organizationId, version)
        if (count != 1) conflict()
        audit(organizationId, userId, version + 1, "SYNTHETIC_SUBMITTED", now)
        return SupplierOnboardingContext(organizationId, find(organizationId) ?: error("Missing submitted application"))
    }

    private fun audit(organizationId: String, actor: String, version: Int, action: String, now: String) {
        // The event and state transition commit together; no document content,
        // credential, contact details or user-entered application fields in audit.
        jdbc.update("INSERT INTO proof_supplier_application_event (organization_id, application_version, actor_id, event_type, occurred_at) VALUES (?, ?, ?, ?, ?)", organizationId, version, actor, action, now)
    }

    private fun draftInput(body: Map<String, Any?>): DraftInput {
        if (body.keys != setOf("expectedVersion", "displayName", "countryCode", "supplierType", "proposedCategory")) invalid("Invalid draft fields")
        val name = (body["displayName"] as? String)?.trim() ?: invalid("Display name required")
        if (!name.startsWith("Synthetic ") || name.length !in 11..120 || name.any { it.isISOControl() } || name.contains('@')) invalid("Use a synthetic business name beginning with Synthetic")
        val country = body["countryCode"] as? String ?: invalid("Country code required")
        if (!Regex("[A-Z]{2}").matches(country)) invalid("Use a two-letter declared country code")
        val supplierType = body["supplierType"] as? String ?: invalid("Supplier type required")
        if (supplierType !in supplierTypes) invalid("Unsupported supplier type")
        val category = body["proposedCategory"] as? String ?: invalid("Proposed category required")
        if (category !in categories) invalid("Unsupported proof category")
        return DraftInput(version(body["expectedVersion"]), name, country, supplierType, category)
    }

    private fun version(value: Any?): Int = when (value) {
        is Int -> value.takeIf { it in 0..1_000_000 } ?: invalid("Invalid expected version")
        is Long -> value.takeIf { it in 0L..1_000_000L }?.toInt() ?: invalid("Invalid expected version")
        else -> invalid("Invalid expected version")
    }
    private fun invalid(message: String): Nothing = throw ResponseStatusException(HttpStatus.BAD_REQUEST, message)
    private fun conflict(): Nothing = throw ResponseStatusException(HttpStatus.CONFLICT, "Application changed or is no longer editable; reload")
}

@RestController
@RequestMapping("/api/v1/organizations/{organizationId}/supplier-application")
class SupplierOnboardingProofController(private val service: SupplierOnboardingProofService) {
    @GetMapping
    fun read(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String) = noStore(service.read(subject(jwt), organizationId))

    @PutMapping("/draft")
    fun draft(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @RequestBody body: Map<String, Any?>) =
        noStore(service.saveDraft(subject(jwt), organizationId, body))

    @PostMapping("/submit")
    fun submit(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @RequestBody body: Map<String, Any?>) =
        noStore(service.submit(subject(jwt), organizationId, body))

    private fun noStore(context: SupplierOnboardingContext): ResponseEntity<SupplierOnboardingContext> =
        ResponseEntity.ok().cacheControl(CacheControl.noStore().cachePrivate()).body(context)

    private fun subject(jwt: Jwt): String = jwt.subject ?: throw ResponseStatusException(HttpStatus.UNAUTHORIZED, "Authenticated subject required")
}
