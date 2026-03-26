package vasp.backend.integration.stockMovement.purchaseReturnWaybillTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.currency.CurrencyDto;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.movement.purchaseReturnWaybill.PurchaseReturnWaybillCreateDto;
import vasp.backend.dto.movement.purchaseReturnWaybill.PurchaseReturnWaybillDetailsCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.dto.tax.TaxDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.enums.movement.StockTransactionType;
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

public class PurchaseReturnWaybillTestHelper {

    /**
     * Creates a Sale Waybill document using color tracking.
     */
    public static DocumentResponseDto createWithColorTracking(
            WarehouseDto warehouse,
            List<ColorAndQuantityDto> colors,
            StockDto stockDto,
            CustomerDto customerDto,
            CurrencyDto currencyDto,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {

        List<PurchaseReturnWaybillDetailsCreateDto> details = new ArrayList<>();
        int lineNumber = 0;

        for (var color : colors) {
            lineNumber++;

            // Filter stock color
            List<SearchRequestDto> filters = List.of(
                    new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, color.colorName())
            );
            ColorDto colorDto = ColorTestHelper.filterColor(filters, mockMvc, objectMapper, authHeader);

            // Build partial color mapping
            List<PartialColorCreateDto> partialColors =
                    List.of(new PartialColorCreateDto(colorDto.id(), color.quantity()));

            BigDecimal qty = BigDecimal.TEN;
            BigDecimal subTotal = BigDecimal.TEN;
            BigDecimal netAmount = BigDecimal.TEN;

            var line = createDetailLineByStock(
                    lineNumber,
                    stockDto,
                    warehouse,
                    partialColors,
                    null,
                    null,
                    null,
                    qty,
                    BigDecimal.ONE,
                    subTotal,
                    netAmount,
                    stockDto.tax(),
                    BigDecimal.ZERO,
                    stockDto.exciseTax(),
                    BigDecimal.ZERO,
                    customerDto.omvTaxType(),
                    BigDecimal.ZERO
            );

            details.add(line);
        }

        PurchaseReturnWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(data),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Creates a Sale Waybill document using size tracking.
     */
    public static DocumentResponseDto createWithSizeTracking(
            WarehouseDto warehouse,
            List<SizeAndQuantityDto> sizes,
            StockDto stockDto,
            CustomerDto customerDto,
            CurrencyDto currencyDto,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {

        List<PurchaseReturnWaybillDetailsCreateDto> details = new ArrayList<>();
        int lineNumber = 0;

        for (var size : sizes) {
            lineNumber++;

            // Filter size
            List<SearchRequestDto> filters = List.of(
                    new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, size.sizeName())
            );
            SizeDto sizeDto = SizeTestHelper.filterSize(filters, mockMvc, objectMapper, authHeader);

            // Build partial size mapping
            List<PartialSizeCreateDto> partialSizes =
                    List.of(new PartialSizeCreateDto(sizeDto.id(), size.quantity()));

            BigDecimal qty = BigDecimal.TEN;
            BigDecimal subTotal = BigDecimal.TEN;
            BigDecimal netAmount = BigDecimal.TEN;

            var line = createDetailLineByStock(
                    lineNumber,
                    stockDto,
                    warehouse,
                    null,
                    partialSizes,
                    null,
                    null,
                    qty,
                    BigDecimal.ONE,
                    subTotal,
                    netAmount,
                    stockDto.tax(),
                    BigDecimal.ZERO,
                    stockDto.exciseTax(),
                    BigDecimal.ZERO,
                    customerDto.omvTaxType(),
                    BigDecimal.ZERO
            );

            details.add(line);
        }

        PurchaseReturnWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(data),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Creates a Sale Waybill document using batch tracking.
     */
    public static DocumentResponseDto createWithBatchTracking(
            WarehouseDto warehouse,
            UUID batchId,
            StockDto stockDto,
            CustomerDto customerDto,
            CurrencyDto currencyDto,
            BigDecimal lineQuantity,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {

        List<PurchaseReturnWaybillDetailsCreateDto> details = new ArrayList<>();

        var line = createDetailLineByStock(
                1,
                stockDto,
                warehouse,
                null,
                null,
                null,
                batchId,
                BigDecimal.ZERO,
                BigDecimal.ONE,
                BigDecimal.ZERO,
                BigDecimal.ZERO,
                stockDto.tax(),
                BigDecimal.ZERO,
                stockDto.exciseTax(),
                BigDecimal.ZERO,
                customerDto.omvTaxType(),
                BigDecimal.ZERO
        );

        details.add(line);

        PurchaseReturnWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(data),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Creates a Sale Waybill document using serial number tracking.
     */
    public static DocumentResponseDto createWithSerialNumberTracking(
            WarehouseDto warehouse,
            List<UUID> serialNumbers,
            StockDto stockDto,
            CustomerDto customerDto,
            CurrencyDto currencyDto,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {

        List<PurchaseReturnWaybillDetailsCreateDto> details = new ArrayList<>();

        BigDecimal qty = BigDecimal.valueOf(serialNumbers.size());
        BigDecimal subTotal = qty;
        BigDecimal netAmount = qty;

        var line = createDetailLineByStock(
                1,
                stockDto,
                warehouse,
                null,
                null,
                serialNumbers,
                null,
                qty,
                BigDecimal.ONE,
                subTotal,
                netAmount,
                stockDto.tax(),
                BigDecimal.ZERO,
                stockDto.exciseTax(),
                BigDecimal.ZERO,
                customerDto.omvTaxType(),
                BigDecimal.ZERO
        );

        details.add(line);

        PurchaseReturnWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(data),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Builds the SaleWaybill header DTO.
     */
    public static PurchaseReturnWaybillCreateDto buildDocHeaders(
            List<PurchaseReturnWaybillDetailsCreateDto> details,
            UUID accountId,
            UUID currencyId) {

        return PurchaseReturnWaybillCreateDto.builder()
                .documentSerial("TST1")
                .documentDate(LocalDate.now())
                .accountId(accountId)
                .currencyId(currencyId)
                .deliveryDate(LocalDate.now())
                .exchangeRate(BigDecimal.ONE)
                .movementGroup1(null)
                .movementGroup2(null)
                .movementGroup3(null)
                .externalDocumentNumber(null)
                .externalDocumentDate(null)
                .branchId(null)
                .stockTransactionType(StockTransactionType.RETAIL)
                .details(new ArrayList<>(details))
                .build();
    }

    /**
     * Builds a SaleWaybill detail line using stock and tracking options.
     */
    public static PurchaseReturnWaybillDetailsCreateDto createDetailLineByStock(
            Integer lineNumber,
            StockDto stock,
            WarehouseDto fromWarehouse,
            List<PartialColorCreateDto> colors,
            List<PartialSizeCreateDto> sizes,
            List<UUID> serialNumbers,
            UUID batchId,
            BigDecimal qty,
            BigDecimal unitPrice,
            BigDecimal subTotal,
            BigDecimal netAmount,
            TaxDto vatType,
            BigDecimal vatAmount,
            TaxDto exciseTaxType,
            BigDecimal exciseTaxAmount,
            TaxDto omvTaxType,
            BigDecimal omvTaxAmount) {

        return PurchaseReturnWaybillDetailsCreateDto.builder()
                .lineNumber(lineNumber)
                .productId(stock.id())
                .stockUnitId(stock.units().getFirst().id())
                .fromWarehouseId(fromWarehouse.id())
                .quantity(qty)
                .unitPrice(unitPrice)
                .subTotal(subTotal)
                .netAmount(netAmount)
                .vatTypeId(vatType != null ? vatType.id() : null)
                .vatAmount(vatAmount)
                .exciseTaxTypeId(exciseTaxType != null ? exciseTaxType.id() : null)
                .exciseTaxAmount(exciseTaxAmount)
                .omvTaxTypeId(omvTaxType != null ? omvTaxType.id() : null)
                .omvTaxAmount(omvTaxAmount)
                .discountAmount(BigDecimal.ZERO)
                .promotionAmount(BigDecimal.ZERO)
                .giftAmount(BigDecimal.ZERO)
                .roadTaxAmount(BigDecimal.ZERO)
                .netWeight(null)
                .responsibilityCenterId(null)
                .projectId(null)
                .priceTypeId(null)
                .salesPersonId(null)
                .lineDescription(null)
                .batchId(batchId)
                .colors(colors)
                .sizes(sizes)
                .serialNumbers(serialNumbers)
                .build();
    }

    /**
     * Executes the SaleWaybill create POST request.
     */
    private static ResultActions performCreateRequest(
            PurchaseReturnWaybillCreateDto dto,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {

        return mockMvc.perform(
                post("/api/movement/purchase-return-waybill")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto))
        );
    }
}
