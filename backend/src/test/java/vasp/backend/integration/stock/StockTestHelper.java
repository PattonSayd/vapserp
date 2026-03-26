package vasp.backend.integration.stock;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import jakarta.persistence.Tuple;
import org.hamcrest.Matchers;
import org.jetbrains.annotations.NotNull;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.stock.StockCategoryDto;
import vasp.backend.dto.stock.StockCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.StockListDto;
import vasp.backend.dto.stock.batch.BatchReadDto;
import vasp.backend.dto.stock.brand.StockBrandDto;
import vasp.backend.dto.stock.color.ColorGroupDto;
import vasp.backend.dto.stock.manufacturer.ManufacturerDto;
import vasp.backend.dto.stock.size.SizeGroupDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupDto;
import vasp.backend.dto.stock.unit.StockUnitPartialCreateDto;
import vasp.backend.dto.stock.unit.UnitDto;
import vasp.backend.enums.stock.ProductType;
import vasp.backend.integration.batch.BatchCardTestHelper;
import vasp.backend.integration.common.SearchRequestBuilderTest;
import vasp.backend.integration.stock.brand.BrandTestHelper;
import vasp.backend.integration.stock.category.StockCategoryTestHelper;
import vasp.backend.integration.stock.color.ColorGroupDetailTestHelper;
import vasp.backend.integration.stock.manufacturer.ManufacturerTestHelper;
import vasp.backend.integration.stock.size.SizeGroupDetailTestHelper;
import vasp.backend.integration.stock.subGroup.StockSubGroupTestHelper;
import vasp.backend.integration.stock.units.UnitTestHelper;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * Utility methods for creating a valid Stock through the API in integration tests.
 */
public final class StockTestHelper {

    private StockTestHelper() { /* util class */ }

    /**
     * Creates a valid Stock via API and asserts success.
     */
    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Fetch all required dependencies to build a valid StockCreateDto
        Dependencies d = fetchDependencies(mockMvc, objectMapper, authHeader);
        // Build the payload
        StockCreateDto payload = buildValidStockCreateDto(d);
        // Perform the create request
        performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void testCreateWithPartialAndSerialNumberTracking(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        String stockCode = "12345678";

        // Unit
        UnitDto unit = UnitTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        // Stock unit creation dto
        final StockUnitPartialCreateDto mainUnit = getStockUnitPartialCreateDto(unit);

        StockCreateDto payload = StockCreateDto
                .builder()
                .type(ProductType.INVOICE_PRODUCT)
                .name("e2EIntTest")
                .code(stockCode)
                .serialNumberTracking(true)
                .trackingPartialNumber(true)
                .stockUnits(List.of(mainUnit))
                .build();

        // Perform the create request
        performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static StockListDto getRandomFirstStock(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //create stock
        create(mockMvc, objectMapper, authHeader);
        //get stock list
        String json = mockMvc.perform(post("/api/stock/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.content.length()", Matchers.greaterThan(0)))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse response
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert to list
        List<StockListDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<StockListDto>>() {
                }
        );
        //return first stock
        return list.getFirst();
    }

    public static StockDto testGetByIdMethod(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Arrange — ensure at least one stock exists
        StockListDto stockList = getRandomFirstStock(mockMvc, objectMapper, authHeader);
        // Act — perform GET by ID
        MockHttpServletRequestBuilder request = MockMvcRequestBuilders
                .get("/api/stock/{id}", stockList.id())
                .header("Authorization", authHeader)
                .accept(MediaType.APPLICATION_JSON);

        // Parse the response to StockDto
        String json = mockMvc.perform(request)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        // Parse the response assuming it's wrapped in a response object
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");

        // Convert JsonNode to StockDto
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                    new TypeReference<>() {
                }
        );
    }

    /**
     * Creates a Stock with color tracking enabled and specified colors.
     */
    public static StockDto createStockWithColorTracking(List<String> colorNameList, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        return createStock(colorNameList, null, false, false, mockMvc, objectMapper, authHeader);
    }

    /**
     * Creates a Stock with size tracking enabled and specified sizes.
     */
    public static StockDto createStockWithSizeTracking(List<String> sizes, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        return createStock(null, sizes, false, false, mockMvc, objectMapper, authHeader);
    }

    /**
     * Creates a Stock with serial number tracking enabled.
     */
    public static StockDto createStockWithSerialNumberTracking(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        return createStock(null, null, true, false, mockMvc, objectMapper, authHeader);
    }

    public static StockDto createStockWithBatchTracking(String batchNo, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

           StockDto stockDto =  createStock(null, null, false, true, mockMvc, objectMapper, authHeader);

           BatchCardTestHelper.create(batchNo,stockDto,mockMvc, objectMapper, authHeader);

           return stockDto;
    }


    /**
     * Internal helper to create stock with color tracking.
     */
    private static StockDto createStock(List<String> colorNameList,
                                        List<String> sizes,
                                        Boolean trackingBySerialNumber,
                                        Boolean trackingByPartialNumber,
                                        MockMvc mockMvc,
                                        ObjectMapper objectMapper,
                                        String authHeader) throws Exception {
        // Color group (ensures color + group exist)
        ColorGroupDto colorGroup = null;
        if (colorNameList != null) {
            colorGroup = ColorGroupDetailTestHelper.createColorGroupWithColors(colorNameList, mockMvc, objectMapper, authHeader);
        }
        // Size group (ensures Size + group exist)
        SizeGroupDto sizeGroup = null;
        //create size group only if sizes provided
        if (sizes != null) {
            sizeGroup = SizeGroupDetailTestHelper.createSizeGroupWithSizes(sizes, mockMvc, objectMapper, authHeader);
        }
        // Unit
        UnitDto unit = UnitTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        // Stock unit creation dto
        final StockUnitPartialCreateDto mainUnit = getStockUnitPartialCreateDto(unit);
        // Define a unique stock code for filtering later
        String stockCode = "12345678";
        // Build payload
        StockCreateDto payload = StockCreateDto
                .builder()
                .type(ProductType.INVOICE_PRODUCT)
                .name("e2EIntTest")
                .code(stockCode)
                .serialNumberTracking(trackingBySerialNumber)
                .colorGroupId(colorGroup != null ? colorGroup.id() : null)
                .trackingByColor(colorGroup != null)
                .trackingPartialNumber(trackingByPartialNumber)
                .sizeGroupId(sizeGroup != null ? sizeGroup.id() : null)
                .trackingBySize(sizeGroup != null)
                .stockUnits(List.of(mainUnit))
                .build();

        // Perform the create request
        performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));


        //now filter by code to get the created stock id
        List<SearchRequestDto> filters = List.of(
                new SearchRequestDto("code", SearchRequestDto.SearchOperator.EQUAL, stockCode)
        );

        //filter stock
        StockListDto stockListDto = filterStock(filters, mockMvc, objectMapper, authHeader);
        //get full stock dto by id
        return getStockById(stockListDto.id(), mockMvc, objectMapper, authHeader);
    }

    /**
     * Helper to get StockDto by ID.
     */
    private static StockDto getStockById(UUID stockId, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Perform GET by ID
        MockHttpServletRequestBuilder request = MockMvcRequestBuilders
                .get("/api/stock/{id}", stockId)
                .header("Authorization", authHeader)
                .accept(MediaType.APPLICATION_JSON);

        // Parse the response to StockDto
        String json = mockMvc.perform(request)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        // Parse the response assuming it's wrapped in a response object
        JsonNode rootNode = objectMapper.readTree(json);
        JsonNode dataNode = rootNode.path("data");

        // Convert JsonNode to StockDto
        return objectMapper.readValue(
                objectMapper.treeAsTokens(dataNode),
                new TypeReference<>() {
                }
        );
    }

    /**
     * Filters stocks based on provided criteria and returns the first matching StockListDto.
     */
    private static StockListDto filterStock(List<SearchRequestDto> filters, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //build pagination and filter
        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);
        //then get list and return first item
        String json = mockMvc.perform(post("/api/stock/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(filter)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.content.length()", Matchers.equalTo(1)))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse json
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert to list
        return objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<StockListDto>>() {
                }
        ).getFirst();
    }

    /**
     * Builds a StockUnitPartialCreateDto for the given unit.
     */
    @NotNull
    public static StockUnitPartialCreateDto getStockUnitPartialCreateDto(UnitDto unit) {
        return new StockUnitPartialCreateDto(
                unit.id(),
                BigDecimal.valueOf(1.4D),
                true,
                BigDecimal.valueOf(2D),
                BigDecimal.valueOf(3D),
                BigDecimal.valueOf(5D)
        );
    }

    /**
     * Builds a ready-to-send valid StockCreateDto using provided dependencies.
     */
    public static StockCreateDto buildValidStockCreateDto(Dependencies d) {
        // --- Test constants (names/ids used in assertions can be centralized here)

        Faker faker = new Faker();
        // --- Identifiers
        final String code =faker.code().ean8();
        final String barcode = faker.code().ean8();
        final String vendorCode = "e2EIntTest";
        final String name = faker.commerce().productName();

        // --- Prices/quantities
        final BigDecimal purchasePrice = BigDecimal.valueOf(200.0D);
        final long minQty = 10L;
        final long maxQty = 100L;

        // --- Units
        final StockUnitPartialCreateDto mainUnit = getStockUnitPartialCreateDto(d.unit);

        // --- Feature flags (name them so intent is obvious)
        final boolean isBatchTracked = false;
        final boolean isSerialTracked = false;
        final boolean hasExpirationDate = false;
        final boolean allowNegativeStock = false;
        final boolean isActive = true;
        final boolean isWeighed = false;
        final boolean isReturnable = true;
        final boolean isService = false;
        final boolean isVirtual = false;
        final boolean isBundle = false;
        final boolean isGiftCard = false;
        final boolean isFuel = false;

        // --- Build and return the DTO
        return new StockCreateDto(
                code,
                barcode,
                vendorCode,
                name,
                d.subGroup.stockMainGroup().id(),
                d.subGroup.id(),
                d.manufacturer.id(),
                d.category.id(),
                d.colorGroup.id(),
                null,                 // colorId (unused in this scenario)
                d.brand.id(),
                null,                 // modelId
                null,
                null,
                BigDecimal.valueOf(0.0),
                null,                 // seasonId
                null,                 // sizeGroupId
                ProductType.INVOICE_PRODUCT,
                isBatchTracked,
                isSerialTracked,
                hasExpirationDate,
                allowNegativeStock,
                isActive,
                isWeighed,
                isReturnable,
                isService,
                isVirtual,
                isBundle,
                isGiftCard,
                isFuel,
                purchasePrice,
                minQty,
                maxQty,
                false,                // hasImage
                null,                 // description
                List.of(mainUnit),
                null,                 // barcodeList
                null                  // attributes
        );
    }

    /**
     * Pulls together everything required to build a valid stock payload.
     */
    public static Dependencies fetchDependencies(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Main/Sub group
        StockSubGroupDto subGroup = StockSubGroupTestHelper.getRandomSubSubGroup(mockMvc, objectMapper, authHeader);
        // Manufacturer
        ManufacturerDto manufacturer = ManufacturerTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        // Category
        StockCategoryDto category = StockCategoryTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        // Color group (ensures color + group exist)
        ColorGroupDto colorGroup = ColorGroupDetailTestHelper.createColorGroupDetailAndReturnColorGroup(mockMvc, objectMapper, authHeader);
        // Brand
        StockBrandDto brand = BrandTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        // Unit
        UnitDto unit = UnitTestHelper.getRandom(mockMvc, objectMapper, authHeader);

        return new Dependencies(subGroup, manufacturer, category, colorGroup, brand, unit);
    }

    /**
     * Simple carrier for required related entities.
     */
    public record Dependencies(
            StockSubGroupDto subGroup,
            ManufacturerDto manufacturer,
            StockCategoryDto category,
            ColorGroupDto colorGroup,
            StockBrandDto brand,
            UnitDto unit
    ) {
    }

    /**
     * Overload: perform the POST with an already prepared payload.
     */
    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              StockCreateDto payload) throws Exception {
        return mockMvc.perform(post("/api/stock")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(payload)));
    }
}
