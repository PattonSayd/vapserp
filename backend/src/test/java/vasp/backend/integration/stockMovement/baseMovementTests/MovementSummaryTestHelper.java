package vasp.backend.integration.stockMovement.baseMovementTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.integration.stock.color.ColorTestHelper;
import vasp.backend.integration.stock.size.SizeTestHelper;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class MovementSummaryTestHelper {

    public static BigDecimal checkColorQuantity(UUID stockId,
                                                String colorName,
                                                UUID warehouseId,
                                                MockMvc mockMvc,
                                                ObjectMapper objectMapper,
                                                String authHeader) throws Exception {

        List<SearchRequestDto> filters = List.of(
                new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, colorName)
        );
        //get color by name
        ColorDto colorDto = ColorTestHelper.filterColor(filters, mockMvc, objectMapper, authHeader);
        //perform request
        var request = get("/api/color-movements/summary/checkStockByColor")
                .header(HttpHeaders.AUTHORIZATION, authHeader)
                .accept(MediaType.APPLICATION_JSON)
                .param("stockId", stockId.toString())
                .param("colorId", colorDto.id().toString());

        //add warehouseId if not null
        if (warehouseId != null) {
            request.param("warehouseId", warehouseId.toString());
        }
        //perform request and validate response
        String json = mockMvc.perform(request)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse response
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");
        //return result as BigDecimal
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                });

    }

    public static BigDecimal checkSizeQuantity(UUID stockId,
                                               String sizeName,
                                               UUID warehouseId,
                                               MockMvc mockMvc,
                                               ObjectMapper objectMapper,
                                               String authHeader) throws Exception {

        List<SearchRequestDto> filters = List.of(
                new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, sizeName)
        );
        //get size by name
        SizeDto sizeDto = SizeTestHelper.filterSize(filters, mockMvc, objectMapper, authHeader);
        //perform request
        var request = get("/api/size-movements/summary/checkStockBySize")
                .header(HttpHeaders.AUTHORIZATION, authHeader)
                .accept(MediaType.APPLICATION_JSON)
                .param("stockId", stockId.toString())
                .param("sizeId", sizeDto.id().toString());

        //add warehouseId if not null
        if (warehouseId != null) {
            request.param("warehouseId", warehouseId.toString());
        }
        //perform request and validate response
        String json = mockMvc.perform(request)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse response
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");
        //return result as BigDecimal
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                });

    }


    public static BigDecimal checkSerialNumberQuantity(String serialNumber,
                                                       UUID warehouseId,
                                                       MockMvc mockMvc,
                                                       ObjectMapper objectMapper,
                                                       String authHeader) throws Exception {

        //perform request
        var request = get("/api/serial-number-movements/summary/getSerialNumberQuantityWithWarehouse")
                .header(HttpHeaders.AUTHORIZATION, authHeader)
                .accept(MediaType.APPLICATION_JSON)
                .param("serialNumber", serialNumber)
                .param("warehouseId", warehouseId.toString());

        //perform request and validate response
        String json = mockMvc.perform(request)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse response
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");
        //return result as BigDecimal
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                });
    }

    public static BigDecimal checkBatchQuantity(
            UUID batchId,
            UUID warehouseId,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {
        //perform request
        var request = get("/api/batch-movements/summary/getStockBatchQuantityByWarehouseId")
                .header(HttpHeaders.AUTHORIZATION, authHeader)
                .accept(MediaType.APPLICATION_JSON)
                .param("warehouseId", warehouseId.toString())
                .param("batchId", batchId.toString());

        //perform request and validate response
        String json = mockMvc.perform(request)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse response
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");
        //return result as BigDecimal
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                });
    }
}

