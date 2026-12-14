package ug.co.tradeshift.api.suppliers

import org.junit.jupiter.api.Test
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc
import org.springframework.boot.test.context.SpringBootTest
import org.springframework.test.web.servlet.MockMvc
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.status

@SpringBootTest
@AutoConfigureMockMvc
class PublicSupplierIntegrationTest @Autowired constructor(
    private val mvc: MockMvc
) {
    @Test
    fun anonymousVisitorCanReadPublicSupplierDirectory() {
        mvc.perform(get("/api/v1/public/suppliers"))
            .andExpect(status().isOk)
            .andExpect(jsonPath("$.length()").value(3))
            .andExpect(jsonPath("$[0].publicationStatus").value("PUBLIC"))
            .andExpect(jsonPath("$[0].name").value("Lakeview Office Supplies"))
            .andExpect(jsonPath("$[0].organizationId").doesNotExist())
            .andExpect(jsonPath("$[0].userId").doesNotExist())
    }

    @Test
    fun protectedOrganisationRecordsRemainProtected() {
        mvc.perform(get("/api/v1/organizations/org-a/records/record-a"))
            .andExpect(status().isUnauthorized)
    }
}
