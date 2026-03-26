package vasp.backend.integration.stockMovement.warehouseShipping;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingCreateDto;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingDetailsCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.integration.common.ColorAndQuantityDto;
import vasp.backend.integration.common.SizeAndQuantityDto;
import vasp.backend.integration.stock.color.ColorTestHelper;
import vasp.backend.integration.stock.size.SizeTestHelper;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class WarehouseShippingTestHelper {

    public static DocumentResponseDto createWithColorTracking(WarehouseDto fromWarehouse, WarehouseDto toWarehouse, WarehouseDto shippingWarehouse,
                                                              List<ColorAndQuantityDto> colors,
                                                              StockDto stockDto,
                                                              MockMvc mockMvc,
                                                              ObjectMapper objectMapper,
                                                              String authHeader) throws Exception {
        List<WarehouseShippingDetailsCreateDto> docDetails = new ArrayList<>();

        int lineNumber = 0;

        for (var color : colors) {
            lineNumber++;
            // filter color
            List<SearchRequestDto> filters = List.of(new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, color.colorName()));
            // maybe use color.getName() instead of "GREEN"
            ColorDto colorDto = ColorTestHelper.filterColor(filters, mockMvc, objectMapper, authHeader);
            // create partial color create dto
            List<PartialColorCreateDto> partialColorCreateDtos =
                    List.of(new PartialColorCreateDto(colorDto.id(), color.quantity()));
            // create detail line

            var movementLine = createDetailLineByStock(
                    lineNumber,
                    stockDto,
                    partialColorCreateDtos,
                    null,
                    null,
                    color.quantity(),
                    color.quantity(),
                    color.quantity()
            );
            docDetails.add(movementLine);
        }

        WarehouseShippingCreateDto docHeaders = buildDocHeaders(fromWarehouse.id(), toWarehouse.id(), shippingWarehouse.id(), docDetails);
        //perform create request
        String json = performCreateRequest(docHeaders, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        //parse response
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");
        //convert to DTO
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                });

    }

    public static DocumentResponseDto createWithSerialNumberTracking(WarehouseDto fromWarehouse,
                                                                     WarehouseDto toWarehouse,
                                                                     WarehouseDto shippingWarehouse,
                                                                     List<UUID> serialNumbers,
                                                                     StockDto stockDto,
                                                                     MockMvc mockMvc,
                                                                     ObjectMapper objectMapper,
                                                                     String authHeader) throws Exception {

        List<WarehouseShippingDetailsCreateDto> docDetails = new ArrayList<>();

        // create detail line
        BigDecimal qty = BigDecimal.valueOf(serialNumbers.size());
        BigDecimal subTotal = BigDecimal.valueOf(serialNumbers.size());
        BigDecimal netAmount = BigDecimal.valueOf(serialNumbers.size());

        var movementLine = createDetailLineByStock(
                1,
                stockDto,
                null,
                null,
                serialNumbers,
                qty,
                subTotal,
                netAmount
        );

        docDetails.add(movementLine);
        //build doc headers
        WarehouseShippingCreateDto docHeaders = buildDocHeaders(fromWarehouse.id(), toWarehouse.id(), shippingWarehouse.id(), docDetails);
        //perform create request
        String json = performCreateRequest(docHeaders, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        //parse response
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");
        //convert to DTO
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                });

    }

    public static DocumentResponseDto createWithSizeTracking(WarehouseDto fromWarehouse, WarehouseDto toWarehouse, WarehouseDto shippingWarehouse,
                                                             List<SizeAndQuantityDto> sizes,
                                                             StockDto stockDto,
                                                             MockMvc mockMvc,
                                                             ObjectMapper objectMapper,
                                                             String authHeader) throws Exception {
        List<WarehouseShippingDetailsCreateDto> docDetails = new ArrayList<>();

        int lineNumber = 0;

        for (var size : sizes) {
            lineNumber++;
            // filter color
            List<SearchRequestDto> filters = List.of(new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, size.sizeName()));
            // maybe use color.getName() instead of "GREEN"
            SizeDto sizeDto = SizeTestHelper.filterSize(filters, mockMvc, objectMapper, authHeader);
            // create partial color create dto
            List<PartialSizeCreateDto> partialSizeCreateDtos =
                    List.of(new PartialSizeCreateDto(sizeDto.id(), size.quantity()));
            // create detail line
            BigDecimal subTotal = BigDecimal.TEN;
            BigDecimal netAmount = BigDecimal.TEN;

            var movementLine = createDetailLineByStock(
                    lineNumber,
                    stockDto,
                    null,
                    partialSizeCreateDtos,
                    null,
                    size.quantity(),
                    subTotal,
                    netAmount
            );
            docDetails.add(movementLine);
        }
        //build doc headers
        WarehouseShippingCreateDto docHeaders = buildDocHeaders(fromWarehouse.id(), toWarehouse.id(), shippingWarehouse.id(), docDetails);
        //perform create request
        String json = performCreateRequest(docHeaders, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        //parse response
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");
        //convert to DTO
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                });

    }

    public static void completeShippingDocument(UUID id,
                                                MockMvc mockMvc,
                                                String authHeader) throws Exception {

        performSetDeliveredRequest(id, 1, mockMvc, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data").value(true));
    }

    /*------------------ Private helpers -------------------*/

    /**
     * Build WarehouseTransferCreateDto with headers and details
     */
    private static WarehouseShippingCreateDto buildDocHeaders(UUID fromWarehouse, UUID toWarehouse, UUID shippingWarehouse, List<WarehouseShippingDetailsCreateDto> details) {
        return WarehouseShippingCreateDto.builder()
                .documentDate(LocalDate.now())
                .fromWarehouseId(fromWarehouse)
                .toWarehouseId(toWarehouse)
                .shippingWarehouseId(shippingWarehouse)
                .documentSerial("TST1")
                .details(new ArrayList<>(details)) // defensive copy
                .build();
    }

    /**
     * Create WarehouseTransferDetailsCreateDto line by stock
     */
    private static WarehouseShippingDetailsCreateDto createDetailLineByStock(
            Integer lineNumber,
            StockDto stock,
            List<PartialColorCreateDto> createColors,
            List<PartialSizeCreateDto> createSizes,
            List<UUID> serialNumbers,
            BigDecimal qty,
            BigDecimal subTotal,
            BigDecimal netAmount) {

        return WarehouseShippingDetailsCreateDto.builder()
                .productId(stock.id())
                .stockUnitId(stock.units().getFirst().id())
                .lineNumber(lineNumber)
                .quantity(qty)
                .subTotal(subTotal)
                .unitPrice(BigDecimal.ONE)
                .netAmount(netAmount)
                .colors(createColors)
                .sizes(createSizes)
                .serialNumbers(serialNumbers)
                .isDelivered(false)
                .build();
    }

    /**
     * Perform create request for warehouse transfer
     */
    private static ResultActions performCreateRequest(WarehouseShippingCreateDto dto, MockMvc mockMvc,
                                                      ObjectMapper objectMapper, String authHeader) throws Exception {

        return mockMvc.perform(post("/api/movement/warehouse-shipping")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }

    private static ResultActions performSetDeliveredRequest(
            UUID id,
            Integer lineNumber,
            MockMvc mockMvc,
            String authHeader
    ) throws Exception {

        return mockMvc.perform(
                post("/api/movement/warehouse-shipping/{id}/{lineNumber}", id, lineNumber)
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
        );
    }

}
