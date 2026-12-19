package ug.co.tradeshift.api.records

data class RecordResponse(
    val id: String,
    val organizationId: String,
    val title: String,
    val classification: String
)
