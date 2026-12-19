package ug.co.tradeshift.api.rfq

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
import java.time.temporal.ChronoUnit
import java.util.UUID

data class RfqProofRecord(val id: String, val buyerOrganizationId: String, val title: String, val category: String, val specification: String, val quantity: Int, val unit: String, val destinationCountry: String, val deadline: String, val status: String, val version: Int)
data class QuoteProofRecord(val buyerOrganizationId: String, val rfqId: String, val supplierOrganizationId: String, val rfqVersion: Int, val version: Int, val currency: String, val unitPrice: String, val quantity: Int, val unit: String, val leadTimeDays: Int, val validityUntil: String, val terms: String, val submittedAt: String)
data class RfqProofView(val rfq: RfqProofRecord, val invitees: List<String>, val quotes: List<QuoteProofRecord>)
data class FixtureSupplier(val organizationId: String, val category: String)
data class RfqProofContext(val organizationId: String, val role: String, val rfqs: List<RfqProofView>, val fixtureSuppliers: List<FixtureSupplier>)

data class RfqMessage(val id: String, val sequence: Int, val senderOrganizationId: String, val body: String, val sentAt: String)
data class RfqMessageThread(val organizationId: String, val role: String, val buyerOrganizationId: String, val rfqId: String, val supplierOrganizationId: String, val rfqVersion: Int, val canSend: Boolean, val messages: List<RfqMessage>)
private data class StoredRfqMessage(val message: RfqMessage, val actorId: String)

@Service
class RfqProofService(
    private val jdbc: JdbcTemplate,
    @Value("\${tradeshift.proof.rfq.enabled:false}") private val enabled: Boolean,
    @Value("\${tradeshift.proof.rfq-messaging.enabled:false}") private val messagingEnabled: Boolean = false
) {
    private val categories = setOf("HOUSEHOLD_GENERAL_USE", "PACKAGING_OFFICE_SUPPLIES")
    private val units = setOf("UNIT", "PACK", "BOX", "CARTON")
    private val orgFormat = Regex("[A-Za-z0-9_-]{1,120}")
    private val idFormat = Regex("[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}")
    private val rfqMapper = RowMapper { rs, _ -> RfqProofRecord(rs.getString("rfq_id"), rs.getString("buyer_org"), rs.getString("title"), rs.getString("category"), rs.getString("specification"), rs.getInt("quantity"), rs.getString("unit"), "UG", rs.getString("deadline"), rs.getString("status"), rs.getInt("version")) }
    private val quoteMapper = RowMapper { rs, _ -> QuoteProofRecord(rs.getString("buyer_org"), rs.getString("rfq_id"), rs.getString("supplier_org"), rs.getInt("rfq_version"), rs.getInt("quote_version"), rs.getString("currency"), rs.getString("unit_price"), rs.getInt("quantity"), rs.getString("unit"), rs.getInt("lead_time_days"), rs.getString("validity_until"), rs.getString("terms"), rs.getString("submitted_at")) }
    private fun role(user: String, org: String): String {
        if (!enabled) reject(HttpStatus.NOT_FOUND, "Synthetic RFQ proof disabled")
        if (user.isBlank() || user.length > 120) reject(HttpStatus.UNAUTHORIZED, "Authenticated subject required")
        if (!orgFormat.matches(org)) invalid("Invalid organisation")
        val r = jdbc.query("SELECT role FROM organization_membership WHERE user_id = ? AND organization_id = ? AND active = TRUE FOR UPDATE", { rs, _ -> rs.getString("role") }, user, org).singleOrNull()
        return r?.takeIf { it == "BUYER_OWNER" || it == "SUPPLIER_OWNER" } ?: reject(HttpStatus.FORBIDDEN, "Active proof owner membership required")
    }
    private fun requireRole(user: String, org: String, required: String) { if (role(user, org) != required) reject(HttpStatus.FORBIDDEN, "Wrong organisation role") }
    private fun checkId(id: String) { if (!idFormat.matches(id)) invalid("Invalid RFQ reference") }
    private fun find(buyer: String, id: String, lock: Boolean): RfqProofRecord? = jdbc.query("SELECT * FROM proof_rfq WHERE buyer_org = ? AND rfq_id = ?" + (if (lock) " FOR UPDATE" else ""), rfqMapper, buyer, id).singleOrNull()
    private fun ownQuotes(buyer: String, id: String, supplier: String): List<QuoteProofRecord> = jdbc.query("SELECT * FROM proof_rfq_quote WHERE buyer_org = ? AND rfq_id = ? AND supplier_org = ? ORDER BY quote_version", quoteMapper, buyer, id, supplier)
    private fun fixtureActive(org: String, category: String, lock: Boolean): Boolean = jdbc.query("SELECT active FROM proof_rfq_fixture_supplier WHERE supplier_org = ? AND category = ? AND active = TRUE" + (if (lock) " FOR UPDATE" else ""), { rs, _ -> rs.getBoolean("active") }, org, category).singleOrNull() == true
    private fun isInvited(buyer: String, id: String, supplier: String, version: Int): Boolean = jdbc.queryForObject("SELECT COUNT(*) FROM proof_rfq_invitation WHERE buyer_org = ? AND rfq_id = ? AND supplier_org = ? AND rfq_version = ?", Int::class.java, buyer, id, supplier, version) == 1

    @Transactional
    fun list(user: String, org: String): RfqProofContext {
        val currentRole = role(user, org)
        if (currentRole == "BUYER_OWNER") {
            val rows = jdbc.query("SELECT * FROM proof_rfq WHERE buyer_org = ? ORDER BY rfq_id", rfqMapper, org)
            val views = rows.map { r -> RfqProofView(r,
                jdbc.queryForList("SELECT supplier_org FROM proof_rfq_invitation WHERE buyer_org = ? AND rfq_id = ? ORDER BY supplier_org", String::class.java, org, r.id).map { requireNotNull(it) },
                jdbc.query("SELECT * FROM proof_rfq_quote WHERE buyer_org = ? AND rfq_id = ? ORDER BY supplier_org, quote_version", quoteMapper, org, r.id)) }
            val fixtures = jdbc.query("SELECT supplier_org, category FROM proof_rfq_fixture_supplier WHERE active = TRUE AND supplier_org <> ? ORDER BY supplier_org, category", { rs, _ -> FixtureSupplier(rs.getString("supplier_org"), rs.getString("category")) }, org)
            return RfqProofContext(org, currentRole, views, fixtures)
        }
        // Supplier projection is restricted to its own invitation and quote history. No competitor IDs or quotes.
        val rows = jdbc.query("""
            SELECT r.* FROM proof_rfq r JOIN proof_rfq_invitation i ON i.buyer_org = r.buyer_org AND i.rfq_id = r.rfq_id AND i.rfq_version = r.version
            JOIN proof_rfq_fixture_supplier f ON f.supplier_org = i.supplier_org AND f.category = r.category AND f.active = TRUE
            WHERE i.supplier_org = ? AND r.status = 'ISSUED' ORDER BY r.buyer_org, r.rfq_id
            """.trimIndent(), rfqMapper, org)
        return RfqProofContext(org, currentRole, rows.filter { fixtureActive(org, it.category, true) }.map { r -> RfqProofView(r, emptyList(), ownQuotes(r.buyerOrganizationId, r.id, org)) }, emptyList())
    }

    @Transactional
    fun save(user: String, org: String, id: String, body: Map<String, Any?>): RfqProofRecord {
        requireRole(user, org, "BUYER_OWNER"); checkId(id)
        keys(body, "expectedVersion", "title", "category", "specification", "quantity", "unit", "deadline")
        val version = number(body["expectedVersion"], 0, 1000000)
        val title = text(body["title"], 120); if (!title.startsWith("Synthetic ") || title.length < 11) invalid("Use synthetic RFQ title")
        val category = text(body["category"], 40); if (category !in categories) invalid("Unsupported proof category")
        val spec = text(body["specification"], 1000); val quantity = number(body["quantity"], 1, 1000000)
        val unit = text(body["unit"], 10); if (unit !in units) invalid("Invalid unit")
        val deadline = instant(body["deadline"]).toString()
        val next = version + 1
        val changed = if (version == 0) {
            try { jdbc.update("INSERT INTO proof_rfq (buyer_org, rfq_id, title, category, specification, quantity, unit, deadline, status, version) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'DRAFT', ?)", org, id, title, category, spec, quantity, unit, deadline, next) }
            catch (_: DuplicateKeyException) { conflict() }
        } else jdbc.update("UPDATE proof_rfq SET title = ?, category = ?, specification = ?, quantity = ?, unit = ?, deadline = ?, version = ? WHERE buyer_org = ? AND rfq_id = ? AND status = 'DRAFT' AND version = ?", title, category, spec, quantity, unit, deadline, next, org, id, version)
        if (changed != 1) conflict()
        audit(user, org, id, next, null, null, "DRAFT_SAVED")
        return find(org, id, false) ?: error("Missing RFQ")
    }

    @Transactional
    fun issue(user: String, org: String, id: String, body: Map<String, Any?>): RfqProofRecord {
        requireRole(user, org, "BUYER_OWNER"); checkId(id); keys(body, "expectedVersion", "invitees")
        val version = number(body["expectedVersion"], 1, 1000000)
        val raw = body["invitees"] as? List<*> ?: invalid("Invitees required")
        val invitees = raw.map { it as? String ?: invalid("Invalid invitee") }.sorted()
        if (invitees.size !in 1..5 || invitees.distinct().size != invitees.size || invitees.any { it == org || !orgFormat.matches(it) }) invalid("Invalid invitees")
        val r = find(org, id, true) ?: reject(HttpStatus.NOT_FOUND, "RFQ not found")
        if (r.status != "DRAFT" || r.version != version) conflict()
        val now = Instant.now(); val deadline = Instant.parse(r.deadline)
        if (!deadline.isAfter(now) || deadline.isAfter(now.plus(365, ChronoUnit.DAYS))) invalid("Choose a future response deadline within the proof limit")
        // Explicit fixture allowlist only. No inference of real eligibility from onboarding or catalogue records.
        if (invitees.any { !fixtureActive(it, r.category, true) }) reject(HttpStatus.FORBIDDEN, "Invitee not enabled for this synthetic category")
        val next = version + 1
        if (jdbc.update("UPDATE proof_rfq SET status = 'ISSUED', version = ? WHERE buyer_org = ? AND rfq_id = ? AND version = ? AND status = 'DRAFT'", next, org, id, version) != 1) conflict()
        for (supplier in invitees) jdbc.update("INSERT INTO proof_rfq_invitation (buyer_org, rfq_id, supplier_org, rfq_version) VALUES (?, ?, ?, ?)", org, id, supplier, next)
        audit(user, org, id, next, null, null, "SYNTHETIC_ISSUED")
        return find(org, id, false) ?: error("Missing issued RFQ")
    }

    @Transactional
    fun quote(user: String, org: String, id: String, body: Map<String, Any?>): QuoteProofRecord {
        requireRole(user, org, "SUPPLIER_OWNER"); checkId(id)
        keys(body, "buyerOrganizationId", "expectedRfqVersion", "expectedQuoteVersion", "currency", "unitPrice", "leadTimeDays", "validityUntil", "terms")
        val buyer = text(body["buyerOrganizationId"], 120); if (!orgFormat.matches(buyer)) invalid("Invalid buyer")
        val rfqVersion = number(body["expectedRfqVersion"], 1, 1000001); val quoteVersion = number(body["expectedQuoteVersion"], 0, 19)
        val r = find(buyer, id, true) ?: reject(HttpStatus.FORBIDDEN, "Invitation unavailable")
        if (r.status != "ISSUED" || r.version != rfqVersion || !isInvited(buyer, id, org, r.version) || !fixtureActive(org, r.category, true)) reject(HttpStatus.FORBIDDEN, "Invitation unavailable")
        val now = Instant.now(); if (!Instant.parse(r.deadline).isAfter(now)) conflict()
        val prior = ownQuotes(buyer, id, org).lastOrNull()?.version ?: 0
        if (prior != quoteVersion) conflict()
        val currency = text(body["currency"], 3); val price = text(body["unitPrice"], 12)
        val pricePattern = if (currency == "UGX") Regex("[0-9]{1,9}") else Regex("[0-9]{1,9}(\\.[0-9]{1,2})?")
        if (currency !in setOf("USD", "CNY", "UGX") || !pricePattern.matches(price) || price.toBigDecimal().signum() <= 0) invalid("Invalid indicative price")
        val lead = number(body["leadTimeDays"], 0, 365); val validity = instant(body["validityUntil"])
        if (!validity.isAfter(now) || validity.isAfter(now.plus(365, ChronoUnit.DAYS))) invalid("Invalid quote validity")
        val terms = text(body["terms"], 1000)
        val next = quoteVersion + 1
        jdbc.update("INSERT INTO proof_rfq_quote (buyer_org, rfq_id, supplier_org, rfq_version, quote_version, currency, unit_price, quantity, unit, lead_time_days, validity_until, terms, submitted_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)", buyer, id, org, r.version, next, currency, price, r.quantity, r.unit, lead, validity.toString(), terms, now.toString())
        audit(user, buyer, id, r.version, org, next, "SYNTHETIC_QUOTED")
        return ownQuotes(buyer, id, org).last()
    }

    // A conversation belongs to one exact issued invitation, never to an entire RFQ.
    // Hold the same membership/RFQ/fixture locks as quote submission; the RFQ lock
    // serializes sequence allocation and idempotent retries without a second store.
    private fun conversationAccess(user: String, org: String, buyer: String, id: String, supplier: String, version: Int): Pair<String, RfqProofRecord> {
        if (!messagingEnabled) reject(HttpStatus.NOT_FOUND, "Synthetic messaging proof disabled")
        val currentRole = role(user, org)
        checkId(id)
        if (!orgFormat.matches(buyer) || !orgFormat.matches(supplier) || buyer == supplier || version !in 1..1000001) invalid("Invalid conversation reference")
        if ((currentRole == "BUYER_OWNER" && org != buyer) || (currentRole == "SUPPLIER_OWNER" && org != supplier)) reject(HttpStatus.FORBIDDEN, "Conversation unavailable")
        val r = find(buyer, id, true) ?: reject(HttpStatus.FORBIDDEN, "Conversation unavailable")
        if (r.status != "ISSUED" || r.version != version || !isInvited(buyer, id, supplier, version) || !fixtureActive(supplier, r.category, true)) reject(HttpStatus.FORBIDDEN, "Conversation unavailable")
        return currentRole to r
    }

    private fun threadRows(buyer: String, id: String, supplier: String, version: Int): List<StoredRfqMessage> =
        jdbc.query("""
            SELECT message_id, sequence_number, sender_org, actor_id, message_body, sent_at
            FROM proof_rfq_message
            WHERE buyer_org = ? AND rfq_id = ? AND supplier_org = ? AND rfq_version = ?
            ORDER BY sequence_number
        """.trimIndent(), { rs, _ ->
            StoredRfqMessage(RfqMessage(rs.getString("message_id"), rs.getInt("sequence_number"), rs.getString("sender_org"), rs.getString("message_body"), rs.getString("sent_at")), rs.getString("actor_id"))
        }, buyer, id, supplier, version)

    private fun threadView(org: String, role: String, r: RfqProofRecord, supplier: String, rows: List<StoredRfqMessage>) =
        RfqMessageThread(org, role, r.buyerOrganizationId, r.id, supplier, r.version,
            Instant.parse(r.deadline).isAfter(Instant.now()) && rows.size < 50, rows.map { it.message })

    @Transactional
    fun messages(user: String, org: String, buyer: String, id: String, supplier: String, version: Int): RfqMessageThread {
        val (currentRole, r) = conversationAccess(user, org, buyer, id, supplier, version)
        return threadView(org, currentRole, r, supplier, threadRows(buyer, id, supplier, version))
    }

    @Transactional
    fun sendMessage(user: String, org: String, id: String, body: Map<String, Any?>): RfqMessageThread {
        if (!messagingEnabled) reject(HttpStatus.NOT_FOUND, "Synthetic messaging proof disabled")
        keys(body, "buyerOrganizationId", "supplierOrganizationId", "expectedRfqVersion", "messageId", "body")
        val buyer = text(body["buyerOrganizationId"], 120)
        val supplier = text(body["supplierOrganizationId"], 120)
        val version = number(body["expectedRfqVersion"], 1, 1000001)
        val messageId = text(body["messageId"], 36); checkId(messageId)
        val message = text(body["body"], 1000)
        if (!message.startsWith("Synthetic ") || message.length < 11) invalid("Use synthetic clarification text")
        val (currentRole, r) = conversationAccess(user, org, buyer, id, supplier, version)
        val existing = threadRows(buyer, id, supplier, version)
        // The caller's message ID is only an idempotency key, not authority.
        // A replay is accepted only for the same actor, organisation and text.
        val prior = existing.firstOrNull { it.message.id == messageId }
        if (prior != null) {
            if (prior.actorId != user || prior.message.senderOrganizationId != org || prior.message.body != message) conflict()
            return threadView(org, currentRole, r, supplier, existing)
        }
        val now = Instant.now()
        if (!Instant.parse(r.deadline).isAfter(now) || existing.size >= 50) reject(HttpStatus.CONFLICT, "Synthetic conversation closed or full")
        val next = (existing.lastOrNull()?.message?.sequence ?: 0) + 1
        if (next !in 1..50) reject(HttpStatus.CONFLICT, "Synthetic conversation full")
        // The immutable message row itself records private audit actor and timestamp.
        // Do not copy text or actor IDs into public data, events or operational logs.
        jdbc.update("""
            INSERT INTO proof_rfq_message (buyer_org, rfq_id, supplier_org, rfq_version, message_id, sequence_number, sender_org, actor_id, message_body, sent_at)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """.trimIndent(), buyer, id, supplier, version, messageId, next, org, user, message, now.toString())
        return threadView(org, currentRole, r, supplier, threadRows(buyer, id, supplier, version))
    }

    private fun audit(actor: String, buyer: String, id: String, version: Int, supplier: String?, quoteVersion: Int?, type: String) {
        jdbc.update("INSERT INTO proof_rfq_event (event_id, buyer_org, rfq_id, rfq_version, supplier_org, quote_version, actor_id, event_type, occurred_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)", UUID.randomUUID().toString(), buyer, id, version, supplier, quoteVersion, actor, type, Instant.now().toString())
    }
    private fun keys(body: Map<String, Any?>, vararg expected: String) { if (body.keys != expected.toSet()) invalid("Invalid command fields") }
    private fun text(value: Any?, max: Int): String { val v = (value as? String)?.trim() ?: invalid("Invalid field"); if (v.isEmpty() || v.length > max || v.any { it.isISOControl() && it != '\n' } || v.contains('@')) invalid("Invalid synthetic field"); return v }
    private fun instant(value: Any?): Instant = try { Instant.parse(text(value, 35)) } catch (_: java.time.format.DateTimeParseException) { invalid("Use an explicit UTC timestamp") }
    private fun number(value: Any?, min: Int, max: Int): Int = when (value) { is Int -> value.takeIf { it in min..max } ?: invalid("Invalid number"); is Long -> value.takeIf { it in min.toLong()..max.toLong() }?.toInt() ?: invalid("Invalid number"); else -> invalid("Invalid number") }
    private fun invalid(message: String): Nothing = reject(HttpStatus.BAD_REQUEST, message)
    private fun conflict(): Nothing = reject(HttpStatus.CONFLICT, "RFQ or quote changed, issued or closed; reload")
    private fun reject(status: HttpStatus, message: String): Nothing = throw ResponseStatusException(status, message)
}

@RestController
@RequestMapping("/api/v1/organizations/{organizationId}/rfq-rehearsals")
class RfqProofController(private val service: RfqProofService) {
    @GetMapping fun list(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String) = privateResponse(service.list(subject(jwt), organizationId))
    @PutMapping("/{rfqId}") fun save(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @PathVariable rfqId: String, @RequestBody body: Map<String, Any?>) = privateResponse(service.save(subject(jwt), organizationId, rfqId, body))
    @PostMapping("/{rfqId}/issue") fun issue(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @PathVariable rfqId: String, @RequestBody body: Map<String, Any?>) = privateResponse(service.issue(subject(jwt), organizationId, rfqId, body))
    @PostMapping("/{rfqId}/quote") fun quote(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @PathVariable rfqId: String, @RequestBody body: Map<String, Any?>) = privateResponse(service.quote(subject(jwt), organizationId, rfqId, body))
    @GetMapping("/{rfqId}/messages")
    fun messages(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @PathVariable rfqId: String,
                 @RequestParam buyerOrganizationId: String, @RequestParam supplierOrganizationId: String, @RequestParam expectedRfqVersion: Int) =
        privateResponse(service.messages(subject(jwt), organizationId, buyerOrganizationId, rfqId, supplierOrganizationId, expectedRfqVersion))
    @PostMapping("/{rfqId}/messages")
    fun sendMessage(@AuthenticationPrincipal jwt: Jwt, @PathVariable organizationId: String, @PathVariable rfqId: String, @RequestBody body: Map<String, Any?>) =
        privateResponse(service.sendMessage(subject(jwt), organizationId, rfqId, body))
    private fun subject(jwt: Jwt): String = jwt.subject ?: throw ResponseStatusException(HttpStatus.UNAUTHORIZED, "Authenticated subject required")
    private fun <T : Any> privateResponse(value: T): ResponseEntity<T> = ResponseEntity.ok().cacheControl(CacheControl.noStore().cachePrivate()).body(value)
}
