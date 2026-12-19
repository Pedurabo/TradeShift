package ug.co.tradeshift.api.suppliers

import org.springframework.stereotype.Service

@Service
class PublicSupplierService {
    fun listPublicSuppliers(): List<PublicSupplierResponse> = listOf(
        PublicSupplierResponse(
            id = "supplier-001",
            name = "Lakeview Office Supplies",
            category = "Office supplies",
            description = "Synthetic public supplier profile for office essentials.",
            location = "Kampala, Uganda",
            publicationStatus = "PUBLIC"
        ),
        PublicSupplierResponse(
            id = "supplier-002",
            name = "Greenfield Technology Services",
            category = "Technology",
            description = "Synthetic public supplier profile for technology services.",
            location = "Entebbe, Uganda",
            publicationStatus = "PUBLIC"
        ),
        PublicSupplierResponse(
            id = "supplier-003",
            name = "Pearl Logistics",
            category = "Logistics",
            description = "Synthetic public supplier profile for logistics services.",
            location = "Jinja, Uganda",
            publicationStatus = "PUBLIC"
        )
    )
}
