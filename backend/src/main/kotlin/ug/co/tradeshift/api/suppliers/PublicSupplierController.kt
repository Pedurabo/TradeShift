package ug.co.tradeshift.api.suppliers

import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.RestController

@RestController
@RequestMapping("/api/v1/public/suppliers")
class PublicSupplierController(private val service: PublicSupplierService) {
    @GetMapping
    fun listPublicSuppliers(): List<PublicSupplierResponse> = service.listPublicSuppliers()
}
