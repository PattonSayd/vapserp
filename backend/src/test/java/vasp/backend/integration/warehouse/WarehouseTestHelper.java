package vasp.backend.integration.warehouse;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;
import vasp.backend.dto.warehouse.WarehouseCreateDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.enums.WarehouseEnum;
import vasp.backend.enums.WarehouseType;
import vasp.backend.integration.common.SearchRequestBuilderTest;

import java.math.BigDecimal;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

import static org.hamcrest.Matchers.containsString;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class WarehouseTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        String warehouseName = generateUniqueName();

        WarehouseCreateDto dto =createWarehouseDto(warehouseName);

        mockMvc.perform(post("/api/warehouse")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }


    public static void testNullTotalArea(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        String warehouseName = generateUniqueName();

        WarehouseCreateDto dto =createWarehouseDto(warehouseName,null,BigDecimal.valueOf(100),WarehouseType.MAIN);

        mockMvc.perform(post("/api/warehouse")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data").isEmpty())
                .andExpect(jsonPath("$.error").exists())
                .andExpect(jsonPath("$.error.code").value("1001"))
                .andExpect(jsonPath("$.error.details").isArray())
                .andExpect(jsonPath("$.error.instance").value("/api/warehouse"))
                .andExpect(jsonPath("$.error.timestamp").exists());
    }

    public static void testNullTotalVolume(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        String warehouseName = generateUniqueName();

        WarehouseCreateDto dto =createWarehouseDto(warehouseName,BigDecimal.valueOf(100),null,WarehouseType.MAIN);

        mockMvc.perform(post("/api/warehouse")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data").isEmpty())
                .andExpect(jsonPath("$.error").exists())
                .andExpect(jsonPath("$.error.code").value("1001"))
                .andExpect(jsonPath("$.error.details").isArray())
                .andExpect(jsonPath("$.error.instance").value("/api/warehouse"))
                .andExpect(jsonPath("$.error.timestamp").exists());
    }


    public static void testNullWarehouseType(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        String warehouseName = generateUniqueName();

        WarehouseCreateDto dto =createWarehouseDto(warehouseName,BigDecimal.valueOf(100),BigDecimal.valueOf(100),null);

        mockMvc.perform(post("/api/warehouse")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data").isEmpty())
                .andExpect(jsonPath("$.error").exists())
                .andExpect(jsonPath("$.error.code").value("1001"))
                .andExpect(jsonPath("$.error.details").isArray())
                .andExpect(jsonPath("$.error.instance").value("/api/warehouse"))
                .andExpect(jsonPath("$.error.timestamp").exists());
    }

    public static void testDuplicateName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        String warehouseName = generateUniqueName();
        WarehouseCreateDto dto = createWarehouseDto(warehouseName);

        // First creation - should succeed
        mockMvc.perform(post("/api/warehouse")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        // Second creation with same name - should fail
        mockMvc.perform(post("/api/warehouse")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk()) // Still returns 200 OK
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data").isEmpty())
                .andExpect(jsonPath("$.error").exists())
                .andExpect(jsonPath("$.error.code").value("4006"))
                .andExpect(jsonPath("$.error.details").isArray())
                .andExpect(jsonPath("$.error.instance").value("/api/warehouse"))
                .andExpect(jsonPath("$.error.timestamp").exists());
    }

    //create dti
    private static WarehouseCreateDto createWarehouseDto(String name) {
        return new WarehouseCreateDto(
                name, WarehouseType.MAIN, null, "123456789", "123 Main St",
                "40.7128 N", "74.0060 W",
                BigDecimal.valueOf(25),
                BigDecimal.valueOf(25),
                WarehouseEnum.CONTINUE);
    }

    private static WarehouseCreateDto createWarehouseDto(String name, BigDecimal totalArea, BigDecimal totalVolume, WarehouseType type) {
        return new WarehouseCreateDto(
                name, type, null, "123456789", "123 Main St",
                "40.7128 N", "74.0060 W",
                totalArea,
                totalVolume,
                WarehouseEnum.CONTINUE);
    }

    private static String generateUniqueName() {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        return faker.name().firstName() + faker.number().numberBetween(1, 555);
    }

    public static WarehouseDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post("/api/warehouse/list")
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

        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");

        List<WarehouseDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<WarehouseDto>>() {}
        );

        return list.getFirst();
    }

    public static WarehouseDto createAndReturnByName(String warehouseName,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        WarehouseCreateDto dto =createWarehouseDto(warehouseName);

        mockMvc.perform(post("/api/warehouse")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        List<SearchRequestDto> filters = List.of( new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, warehouseName));

        return filter(filters, mockMvc, objectMapper, authHeader);
    }

    private static WarehouseDto  filter(List<SearchRequestDto> filters, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //build pagination and filter
        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);
        //then get list and return first item
        String json = mockMvc.perform(post("/api/warehouse/list")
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
        return  objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<WarehouseDto>>() {}
        ).getFirst();
    }

}
