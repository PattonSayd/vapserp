package vasp.backend.integration;

import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import vasp.backend.dto.stock.StockCreateDto;
import vasp.backend.enums.stock.ProductType;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * Integration test for Stock endpoints.
 */
public class StockIntegrationTest extends BaseIntegrationTest {

    @Test
    public void testGetStockList() throws Exception {


        String requestResult=mockMvc.perform(post("/api/stock/list")
                        .header("Authorization", authHeader())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();


        //result example
        var exampleResult=requestResult;

    }

//    @Test
//    public void testCreateStock() throws Exception {
//        StockCreateDto stockDto = new StockCreateDto(
//                "Test Product",           // name
//                "TEST001",                // code
//                null,                     // shortName
//                null,                     // foreignName
//                null,                     // mainGroupId
//                null,                     // subGroupId
//                null,                     // manufacturerId
//                null,                     // categoryId
//                null,                     // colorGroupId
//                null,                     // sizeGroupId
//                null,                     // brandId
//                null,                     // supplierId
//                null,                     // taxId
//                null,                     // shelfId
//                null,                     // eTaxId
//                ProductType.INVOICE_PRODUCT, // type
//                false,                    // canBelowZero
//                false,                    // weightProduct
//                false,                    // serialNumberTracking
//                false,                    // trackingPartialNumber
//                false,                    // trackingByColor
//                false,                    // trackingBySize
//                true,                     // availableForOrder
//                true,                     // availableForSale
//                true,                     // availableForPurchase
//                true,                     // availableForReturn
//                false,                    // oddOnly
//                false,                    // useExpiredDate
//                null,                     // margin
//                null,                     // minLevel
//                null,                     // maxLevel
//                null,                     // isDisabled
//                null,                     // barcodes
//                null,                     // stockUnits
//                null,                     // warehouses
//                null                      // prices
//        );
//
//        mockMvc.perform(post("/api/stock")
//                        .header("Authorization", authHeader())
//                        .contentType(MediaType.APPLICATION_JSON)
//                        .content(objectMapper.writeValueAsString(stockDto)))
//                .andDo(print())
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.success").value(true));
//    }

//    @Test
//    public void testGetStockById() throws Exception {
//        StockCreateDto stockDto = new StockCreateDto(
//                "Test Product 2",         // name
//                "TEST002",                // code
//                null,                     // shortName
//                null,                     // foreignName
//                null,                     // mainGroupId
//                null,                     // subGroupId
//                null,                     // manufacturerId
//                null,                     // categoryId
//                null,                     // colorGroupId
//                null,                     // sizeGroupId
//                null,                     // brandId
//                null,                     // supplierId
//                null,                     // taxId
//                null,                     // shelfId
//                null,                     // eTaxId
//                ProductType.INVOICE_PRODUCT, // type
//                false,                    // canBelowZero
//                false,                    // weightProduct
//                false,                    // serialNumberTracking
//                false,                    // trackingPartialNumber
//                false,                    // trackingByColor
//                false,                    // trackingBySize
//                true,                     // availableForOrder
//                true,                     // availableForSale
//                true,                     // availableForPurchase
//                true,                     // availableForReturn
//                false,                    // oddOnly
//                false,                    // useExpiredDate
//                null,                     // margin
//                null,                     // minLevel
//                null,                     // maxLevel
//                null,                     // isDisabled
//                null,                     // barcodes
//                null,                     // stockUnits
//                null,                     // warehouses
//                null                      // prices
//        );
//
//        mockMvc.perform(post("/api/stock")
//                        .header("Authorization", authHeader())
//                        .contentType(MediaType.APPLICATION_JSON)
//                        .content(objectMapper.writeValueAsString(stockDto)))
//                .andDo(print())
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.success").value(true));
//
//        var listResult = mockMvc.perform(post("/api/stock/list")
//                        .header("Authorization", authHeader())
//                        .contentType(MediaType.APPLICATION_JSON)
//                        .content("{}"))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.success").value(true))
//                .andReturn();
//
//        String listResponseBody = listResult.getResponse().getContentAsString();
//        var listJsonResponse = objectMapper.readTree(listResponseBody);
//
//        // Check if we have stocks in the list
//        var content = listJsonResponse.get("data").get("content");
//        if (!content.isEmpty()) {
//            String stockId = content.get(0).get("id").asText();
//            String stockCode = content.get(0).get("code").asText();
//
//            // Get stock by ID
//            mockMvc.perform(get("/api/stock/" + stockId)
//                            .header("Authorization", authHeader()))
//                    .andDo(print())
//                    .andExpect(status().isOk())
//                    .andExpect(jsonPath("$.success").value(true));
//
//        }
//    }
}
