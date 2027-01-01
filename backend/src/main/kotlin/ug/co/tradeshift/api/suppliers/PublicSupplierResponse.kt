package ug.co.tradeshift.api.suppliers

data class PublicSupplierResponse(
    val id: String,
    val name: String,
    val category: String,
    val description: String,
    val location: String,
    val publicationStatus: String
)
