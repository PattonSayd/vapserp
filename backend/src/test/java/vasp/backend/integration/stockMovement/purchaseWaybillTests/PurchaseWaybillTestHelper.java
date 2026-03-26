package vasp.backend.integration.stockMovement.purchaseWaybillTests;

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
import vasp.backend.dto.movement.purchaseWaybill.PurchaseWaybillCreateDto;
import vasp.backend.dto.movement.purchaseWaybill.PurchaseWaybillDetailsCreateDto;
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

public class PurchaseWaybillTestHelper {

    /**
     * Creates a Purchase Waybill using color tracking.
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

        List<PurchaseWaybillDetailsCreateDto> details = new ArrayList<>();
        int lineNumber = 0;

        for (var color : colors) {
            lineNumber++;

            // Fetch color definition from catalog
            List<SearchRequestDto> filters = List.of(
                    new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, color.colorName())
            );
            ColorDto colorDto = ColorTestHelper.filterColor(filters, mockMvc, objectMapper, authHeader);

            // Build the partial color allocation
            List<PartialColorCreateDto> partialColors =
                    List.of(new PartialColorCreateDto(colorDto.id(), color.quantity()));

            // Prepare standard financial values (test defaults)
            BigDecimal qty = BigDecimal.TEN;
            BigDecimal subTotal = BigDecimal.TEN;
            BigDecimal netAmount = BigDecimal.TEN;

            PurchaseWaybillDetailsCreateDto line = createDetailLineByStock(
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
                    BigDecimal.ZERO,
                    customerDto.omvTaxType(),
                    BigDecimal.ZERO
            );

            details.add(line);
        }

        PurchaseWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode dataNode = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Creates a Purchase Waybill using size tracking.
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

        List<PurchaseWaybillDetailsCreateDto> details = new ArrayList<>();
        int lineNumber = 0;

        for (var size : sizes) {
            lineNumber++;

            // Fetch size definition from catalog
            List<SearchRequestDto> filters = List.of(
                    new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, size.sizeName())
            );
            SizeDto sizeDto = SizeTestHelper.filterSize(filters, mockMvc, objectMapper, authHeader);

            List<PartialSizeCreateDto> partialSizes =
                    List.of(new PartialSizeCreateDto(sizeDto.id(), size.quantity()));

            BigDecimal qty = BigDecimal.TEN;
            BigDecimal subTotal = BigDecimal.TEN;
            BigDecimal netAmount = BigDecimal.TEN;

            PurchaseWaybillDetailsCreateDto line = createDetailLineByStock(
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
                    BigDecimal.ZERO,
                    customerDto.omvTaxType(),
                    BigDecimal.ZERO
            );

            details.add(line);
        }

        PurchaseWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode dataNode = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Creates a Purchase Waybill using batch tracking.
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

        List<PurchaseWaybillDetailsCreateDto> details = new ArrayList<>();

        PurchaseWaybillDetailsCreateDto line = createDetailLineByStock(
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
                BigDecimal.ZERO,
                customerDto.omvTaxType(),
                BigDecimal.ZERO
        );

        details.add(line);

        PurchaseWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode dataNode = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Creates a Purchase Waybill using serial number tracking.
     */
    public static DocumentResponseDto createWithSerialNumberTracking(
            WarehouseDto warehouse,
            List<String> serialNumbers,
            StockDto stockDto,
            CustomerDto customerDto,
            CurrencyDto currencyDto,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {

        List<PurchaseWaybillDetailsCreateDto> details = new ArrayList<>();

        BigDecimal qty = BigDecimal.valueOf(serialNumbers.size());
        BigDecimal subTotal = qty;
        BigDecimal netAmount = qty;

        PurchaseWaybillDetailsCreateDto line = createDetailLineByStock(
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
                BigDecimal.ZERO,
                customerDto.omvTaxType(),
                BigDecimal.ZERO
        );

        details.add(line);

        PurchaseWaybillCreateDto headers =
                buildDocHeaders(details, customerDto.id(), currencyDto.id());

        String json = performCreateRequest(headers, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        JsonNode dataNode = objectMapper.readTree(json).path("data");

        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Builds the header DTO for a Purchase Waybill.
     */
    public static PurchaseWaybillCreateDto buildDocHeaders(
            List<PurchaseWaybillDetailsCreateDto> details,
            UUID accountId,
            UUID currencyId) {

        return PurchaseWaybillCreateDto.builder()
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
     * Builds an individual detail line for a Purchase Waybill.
     */
    public static PurchaseWaybillDetailsCreateDto createDetailLineByStock(
            Integer lineNumber,
            StockDto stock,
            WarehouseDto toWarehouse,
            List<PartialColorCreateDto> colors,
            List<PartialSizeCreateDto> sizes,
            List<String> serialNumbers,
            UUID batchId,
            BigDecimal qty,
            BigDecimal unitPrice,
            BigDecimal subTotal,
            BigDecimal netAmount,
            TaxDto vatType,
            BigDecimal vatAmount,
            TaxDto exciseTaxType,
            BigDecimal exciseTaxAmount,
            BigDecimal roadTaxAmount,
            TaxDto omvTaxType,
            BigDecimal omvTaxAmount) {

        return PurchaseWaybillDetailsCreateDto.builder()
                .lineNumber(lineNumber)
                .productId(stock.id())
                .stockUnitId(stock.units().getFirst().id())
                .toWarehouseId(toWarehouse.id())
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
                .roadTaxAmount(roadTaxAmount)
                .discountAmount(BigDecimal.ZERO)
                .promotionAmount(BigDecimal.ZERO)
                .giftAmount(BigDecimal.ZERO)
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
     * Executes the HTTP POST request for Purchase Waybill creation.
     */
    private static ResultActions performCreateRequest(
            PurchaseWaybillCreateDto dto,
            MockMvc mockMvc,
            ObjectMapper objectMapper,
            String authHeader) throws Exception {

        return mockMvc.perform(
                post("/api/movement/purchase-waybill")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto))
        );
    }
}
