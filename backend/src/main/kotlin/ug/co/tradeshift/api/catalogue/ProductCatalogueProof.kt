package ug.co.tradeshift.api.catalogue

import org.springframework.beans.factory.annotation.Value
import org.springframework.dao.DuplicateKeyException
import org.springframework.http.CacheControl
import org.springframework.http.HttpStatus
import org.springframework.http.ResponseEntity
import org.springframework.jdbc.core.JdbcTemplate
import org.springframework.jdbc.core.RowMapper
import org.springframework.security.core.annotation.AuthenticationPrincipal
import org.springframework.security.oauth2.jwt.Jwt
import org.springframework.stereotype.Service
import org.springframework.transaction.annotation.Transactional
import org.springframework.web.bind.annotation.*
import org.springframework.web.server.ResponseStatusException
import java.time.Instant

// Rehearsal data, not eligible product listings. Public discovery never queries these tables.
data class ProductDraftProof(
    val id: String, val organizationId: String, val name: String, val category: String,
    val description: String, val originCountry: String, val minimumOrderQuantity: Int,
    val unit: String, val leadTimeDays: Int, val indicativePrice: String, val currency: String,
    val status: String, val version: Int, val updatedAt: String, val publicationStatus: String = "PRIVATE"
)
data class ProductCatalogueContext(val organizationId: String, val preparationCategory: String, val drafts: List<ProductDraftProof>)
private data class ProductInput(val expectedVersion: Int, val name: String, val description: String, val originCountry: String, val minimumOrderQuantity: Int, val unit: String, val leadTimeDays: Int, val indicativePrice: String, val currency: String)

@Service
class ProductCatalogueProofService(
    private val jdbc: JdbcTemplate,
    @Value("\${tradeshift.proof.catalogue.enabled:false}") private val enabled: Boolean
) {
    private val units = setOf("UNIT", "PACK", "BOX", "CARTON")
    private val currencies = setOf("USD", "CNY", "UGX")
    private val idFormat = Regex("[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}")
    private val mapper = RowMapper { rs, _ -> ProductDraftProof(
        rs.getString("draft_id"), rs.getString("organization_id"), rs.getString("name"), rs.getString("category"),
        rs.getString("description"), rs.getString("origin_country"), rs.getInt("minimum_order_quantity"), rs.getString("unit"),
        rs.getInt("lead_time_days"), rs.getString("indicative_price"), rs.getString("currency"), rs.getString("status"), rs.getInt("version"), rs.getString("updated_at")
    ) }

    private fun prepare(user: String, org: String): String {
        if (!enabled) reject(HttpStatus.NOT_FOUND, "Synthetic catalogue proof disabled")
        if (user.isBlank() || user.length > 120) reject(HttpStatus.UNAUTHORIZED, "Authenticated subject required")
        if (!Regex("[A-Za-z0-9_-]{1,120}").matches(org)) invalid("Invalid organisation reference")
        val roles = jdbc.query("SELECT role FROM organization_membership WHERE user_id = ? AND organization_id = ? AND active = TRUE FOR UPDATE", { rs, _ -> rs.getString("role") }, user, org)
        if (roles.singleOrNull() != "SUPPLIER_OWNER") reject(HttpStatus.FORBIDDEN, "Active supplier-owner membership required")
        // Lock the synthetic application after the membership, using the same lock order as onboarding.
        // Pending is sufficient for *private rehearsal only*, never FR-020 listing eligibility.
        return jdbc.query("SELECT proposed_category FROM proof_supplier_application WHERE organization_id = ? AND status = 'SUBMITTED_PENDING' FOR UPDATE", { rs, _ -> rs.getString("proposed_category") }, org).singleOrNull()
            ?: reject(HttpStatus.CONFLICT, "Submit a synthetic onboarding application before product preparation")
    }

    private fun all(org: String): List<ProductDraftProof> = jdbc.query("SELECT * FROM proof_product_draft WHERE organization_id = ? ORDER BY updated_at DESC, draft_id", mapper, org)
    private fun one(org: String, id: String): ProductDraftProof = jdbc.query("SELECT * FROM proof_product_draft WHERE organization_id = ? AND draft_id = ?", mapper, org, id).singleOrNull()
        ?: reject(HttpStatus.NOT_FOUND, "Draft unavailable")
    private fun checkId(id: String) { if (!idFormat.matches(id)) invalid("Invalid draft reference") }

    @Transactional
    fun list(user: String, org: String): ProductCatalogueContext {
        val category = prepare(user, org)
        return ProductCatalogueContext(org, category, all(org))
    }

    @Transactional
    fun save(user: String, org: String, id: String, body: Map<String, Any?>): ProductDraftProof {
        val category = prepare(user, org)
        checkId(id)
        val input = parse(body)
        val now = Instant.now().toString()
        val next = input.expectedVersion + 1
        val changed = if (input.expectedVersion == 0) {
            val count = jdbc.queryForObject("SELECT COUNT(*) FROM proof_product_draft WHERE organization_id = ?", Int::class.java, org) ?: 0
            if (count >= 100) reject(HttpStatus.CONFLICT, "Synthetic draft capacity reached")
            try {
                jdbc.update("""
                    INSERT INTO proof_product_draft (organization_id, draft_id, name, category, description, origin_country, minimum_order_quantity, unit, lead_time_days, indicative_price, currency, status, version, updated_at)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'DRAFT', ?, ?)
                    """.trimIndent(), org, id, input.name, category, input.description, input.originCountry, input.minimumOrderQuantity, input.unit, input.leadTimeDays, input.indicativePrice, input.currency, next, now)
            } catch (_: DuplicateKeyException) { conflict() }
        } else {
            jdbc.update("""
                UPDATE proof_product_draft SET name = ?, description = ?, origin_country = ?, minimum_order_quantity = ?, unit = ?, lead_time_days = ?, indicative_price = ?, currency = ?, version = ?, updated_at = ?
                WHERE organization_id = ? AND draft_id = ? AND category = ? AND status = 'DRAFT' AND version = ?
                """.trimIndent(), input.name, input.description, input.originCountry, input.minimumOrderQuantity, input.unit, input.leadTimeDays, input.indicativePrice, input.currency, next, now, org, id, category, input.expectedVersion)
        }
        if (changed != 1) conflict()
        event(org, id, next, user, "DRAFT_SAVED", now)
        return one(org, id)
    }

    @Transactional
    fun archive(user: String, org: String, id: String, body: Map<String, Any?>): ProductDraftProof {
        prepare(user, org)
        checkId(id)
        if (body.keys != setOf("expectedVersion")) invalid("Invalid archive fields")
        val version = number(body["expectedVersion"], 1, 1_000_000, "version")
        val now = Instant.now().toString()
        val changed = jdbc.update("UPDATE proof_product_draft SET status = 'ARCHIVED', version = ?, updated_at = ? WHERE organization_id = ? AND draft_id = ? AND status = 'DRAFT' AND version = ?", version + 1, now, org, id, version)
        if (changed != 1) conflict()
        event(org, id, version + 1, user, "DRAFT_ARCHIVED", now)
        return one(org, id)
    }

    private fun event(org: String, id: String, version: Int, actor: String, type: String, at: String) {
        jdbc.update("INSERT INTO proof_product_draft_event (organization_id, draft_id, draft_version, actor_id, event_type, occurred_at) VALUES (?, ?, ?, ?, ?, ?)", org, id, version, actor, type, at)
    }

    private fun parse(body: Map<String, Any?>): ProductInput {
        if (body.keys != setOf("expectedVersion", "name", "description", "originCountry", "minimumOrderQuantity", "unit", "leadTimeDays", "indicativePrice", "currency")) invalid("Invalid product draft fields")
        fun field(key: String) = (body[key] as? String)?.trim() ?: invalid("Invalid $key")
        val name = field("name")
        val description = field("description")
        if (!name.startsWith("Synthetic ") || name.length !in 11..120 || name.any { it.isISOControl() } || name.contains('@')) invalid("Use a synthetic product name beginning with Synthetic")
        if (description.length !in 1..1000 || description.any { it.isISOControl() && it != '\n' } || description.contains('@')) invalid("Invalid synthetic description")
        val country = field("originCountry")
        if (!Regex("[A-Z]{2}").matches(country)) invalid("Invalid declared origin")
        val unit = field("unit")
        if (unit !in units) invalid("Invalid order unit")
        val price = field("indicativePrice")
        val currency = field("currency")
        // Exact decimal string, never floating-point or an executable quotation.
        if (price.isEmpty()) {
            if (currency.isNotEmpty()) invalid("Price and currency must be paired")
        } else {
            val pattern = if (currency == "UGX") Regex("[0-9]{1,9}") else Regex("[0-9]{1,9}(\\.[0-9]{1,2})?")
            if (currency !in currencies || !pattern.matches(price) || price.toBigDecimal().signum() <= 0) invalid("Invalid indicative price or currency")
        }
        return ProductInput(number(body["expectedVersion"], 0, 1_000_000, "version"), name, description, country, number(body["minimumOrderQuantity"], 1, 1_000_000, "minimum order"), unit, number(body["leadTimeDays"], 0, 365, "lead time"), price, currency)
    }

    private fun number(value: Any?, min: Int, max: Int, label: String): Int = when (value) {
        is Int -> value.takeIf { it in min..max } ?: invalid("Invalid $label")
        is Long -> value.takeIf { it in min.toLong()..max.toLong() }?.toInt() ?: invalid("Invalid $label")
        else -> invalid("Invalid $label")
    }
    private fun invalid(message: String): Nothing = reject(HttpStatus.BAD_REQUEST, message)
    private fun conflict(): Nothing = reject(HttpStatus.CONFLICT, "Draft already exists, changed or is archived; reload")
    private fun reject(status: HttpStatus, message: String): Nothing = throw ResponseStatusException(status, message)
}

@RestController
@RequestMapping("/api/v1/organizations/{organizationId}/product-drafts")
class ProductCatalogueProofController(private val service: ProductCatalogueProofService) {
    @GetMapping
    fun list(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String) = privateResponse(service.list(subject(jwt), organizationId))
    @PutMapping("/{draftId}")
    fun save(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @PathVariable draftId: String, @RequestBody body: Map<String, Any?>) = privateResponse(service.save(subject(jwt), organizationId, draftId, body))
    @PostMapping("/{draftId}/archive")
    fun archive(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @PathVariable draftId: String, @RequestBody body: Map<String, Any?>) = privateResponse(service.archive(subject(jwt), organizationId, draftId, body))
    private fun subject(jwt: Jwt): String = jwt.subject ?: throw ResponseStatusException(HttpStatus.UNAUTHORIZED, "Authenticated subject required")
    private fun <T : Any> privateResponse(value: T): ResponseEntity<T> = ResponseEntity.ok().cacheControl(CacheControl.noStore().cachePrivate()).body(value)
}
