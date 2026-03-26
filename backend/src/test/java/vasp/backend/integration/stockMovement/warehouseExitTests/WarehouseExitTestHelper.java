package vasp.backend.integration.stockMovement.warehouseExitTests;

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
import vasp.backend.dto.movement.warehouseExit.WarehouseExitCreateDto;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitDetailsCreateDto;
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

public class WarehouseExitTestHelper {

    public static DocumentResponseDto createWithColorTracking(WarehouseDto warehouse,
                                                              List<ColorAndQuantityDto> colors,
                                                              StockDto stockDto,
                                                              MockMvc mockMvc,
                                                              ObjectMapper objectMapper,
                                                              String authHeader) throws Exception {
        List<WarehouseExitDetailsCreateDto> docDetails = new ArrayList<>();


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
            BigDecimal qty = BigDecimal.TEN;
            BigDecimal subTotal = BigDecimal.TEN;
            BigDecimal netAmount = BigDecimal.TEN;

            var movementLine = createDetailLineByStock(
                    lineNumber,
                    stockDto,
                    warehouse,
                    partialColorCreateDtos,
                    null,
                    null,
                    null,
                    qty,
                    subTotal,
                    netAmount
            );
            docDetails.add(movementLine);
        }

        WarehouseExitCreateDto docHeaders = buildDocHeaders(docDetails);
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

    public static DocumentResponseDto createWithSizeTracking(WarehouseDto warehouse,
                                                             List<SizeAndQuantityDto> sizes,
                                                             StockDto stockDto,
                                                             MockMvc mockMvc,
                                                             ObjectMapper objectMapper,
                                                             String authHeader) throws Exception {

        List<WarehouseExitDetailsCreateDto> docDetails = new ArrayList<>();

        int lineNumber = 0;

        for (var size : sizes) {
            lineNumber++;
            // filter color
            List<SearchRequestDto> filters = List.of(
                    new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, size.sizeName())
            );
            // get size dto
            SizeDto sizeDto = SizeTestHelper.filterSize(filters, mockMvc, objectMapper, authHeader);
            // create partial size create dto
            List<PartialSizeCreateDto> partialSizeCreateDtos =
                    List.of(new PartialSizeCreateDto(sizeDto.id(), size.quantity()));

            // create detail line
            BigDecimal qty = BigDecimal.TEN;
            BigDecimal subTotal = BigDecimal.TEN;
            BigDecimal netAmount = BigDecimal.TEN;

            var movementLine = createDetailLineByStock(
                    lineNumber,
                    stockDto,
                    warehouse,
                    null,
                    partialSizeCreateDtos,
                    null,
                    null,
                    qty,
                    subTotal,
                    netAmount
            );
            docDetails.add(movementLine);
        }

        WarehouseExitCreateDto docHeaders = buildDocHeaders(docDetails);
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

    public static DocumentResponseDto createWithBatchTracking(WarehouseDto warehouse,
                                                              UUID batchId,
                                                              StockDto stockDto,
                                                              BigDecimal lineQuantity,
                                                              MockMvc mockMvc,
                                                              ObjectMapper objectMapper,
                                                              String authHeader) throws Exception {

        List<WarehouseExitDetailsCreateDto> docDetails = new ArrayList<>();
        // create detail line
        var movementLine = createDetailLineByStock(
                1,
                stockDto,
                warehouse,
                null,
                null,
                null,
                batchId,
                lineQuantity,
                lineQuantity,
                lineQuantity
        );
        docDetails.add(movementLine);

        WarehouseExitCreateDto docHeaders = buildDocHeaders(docDetails);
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

    public static DocumentResponseDto createWithSerialNumberTracking(WarehouseDto warehouse,
                                                                     List<UUID> serialNumbers,
                                                                     StockDto stockDto,
                                                                     MockMvc mockMvc,
                                                                     ObjectMapper objectMapper,
                                                                     String authHeader) throws Exception {

        List<WarehouseExitDetailsCreateDto> docDetails = new ArrayList<>();
        // create detail line
        BigDecimal qty = BigDecimal.valueOf(serialNumbers.size());
        BigDecimal subTotal = BigDecimal.valueOf(serialNumbers.size());
        BigDecimal netAmount = BigDecimal.valueOf(serialNumbers.size());

        var movementLine = createDetailLineByStock(
                1,
                stockDto,
                warehouse,
                null,
                null,
                serialNumbers,
                null,
                qty,
                subTotal,
                netAmount
        );
        docDetails.add(movementLine);

        WarehouseExitCreateDto docHeaders = buildDocHeaders(docDetails);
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

    public static WarehouseExitCreateDto buildDocHeaders(List<WarehouseExitDetailsCreateDto> details) {
        return WarehouseExitCreateDto.builder()
                .documentDate(LocalDate.now())
                .documentSerial("TST1")
                .details(new ArrayList<>(details)) // defensive copy
                .build();
    }

    public static WarehouseExitDetailsCreateDto createDetailLineByStock(
            Integer lineNumber,
            StockDto stock,
            WarehouseDto toWarehouse,
            List<PartialColorCreateDto> createColors,
            List<PartialSizeCreateDto> createSizes,
            List<UUID> serialNumbers,
            UUID batchId,
            BigDecimal qty,
            BigDecimal subTotal,
            BigDecimal netAmount) {

        return WarehouseExitDetailsCreateDto.builder()
                .productId(stock.id())
                .stockUnitId(stock.units().getFirst().id())
                .lineNumber(lineNumber)
                .fromWarehouseId(toWarehouse.id())
                .quantity(qty)
                .subTotal(subTotal)
                .unitPrice(BigDecimal.ONE)
                .netAmount(netAmount)
                .batchId(batchId)
                .colors(createColors)
                .sizes(createSizes)
                .serialNumbers(serialNumbers)
                .build();
    }


    private static ResultActions performCreateRequest(WarehouseExitCreateDto dto, MockMvc mockMvc,
                                                      ObjectMapper objectMapper, String authHeader) throws Exception {

        return mockMvc.perform(post("/api/movement/warehouse-exit")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }
}
