package vasp.backend.integration.priceTypeTests;


import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.price.PriceTypeDto;
import vasp.backend.dto.price.PriceTypeExpressionCreateDto;
import vasp.backend.dto.price.PriceTypeExpressionDto;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;

import java.math.BigDecimal;
import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Helper for /api/price-type/expression endpoints.
 * NOTE: Controller's create accepts PriceTypeExpressionDto (not *CreateDto*),
 * so we send a DTO with a NamedRef (id+name) for ctPriceType.
 */
public final class PriceTypeExpressionTestHelper {

    private PriceTypeExpressionTestHelper() { /* utility class */ }

    private static final String BASE = "/api/price/price-type-expression";

    // ---------- Happy Path ----------

    /**
     * Creates an expression referencing a real PriceType and asserts success.
     */
    public static PriceTypeExpressionDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Ensure we have a ct price type to reference
        PriceTypeDto ct = PriceTypeTestHelper.createBase(mockMvc, objectMapper, authHeader);

        PriceTypeExpressionCreateDto payload = new PriceTypeExpressionCreateDto(
                ct.id(),
                PriceTypeExpressionOperatorEnum.values()[0],
                BigDecimal.valueOf(3.5)
        );

        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.ctPriceType.id").value(ct.id().toString()))
                .andReturn().getResponse().getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(data), new TypeReference<>() {
        });
    }

    /**
     * Lists expressions and returns the first (ensures at least one exists).
     */
    public static PriceTypeExpressionDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post(BASE + "/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.content.length()", Matchers.greaterThan(0)))
                .andReturn().getResponse().getContentAsString();

        JsonNode content = objectMapper.readTree(json).path("data").path("content");
        List<PriceTypeExpressionDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<>() {
                });
        return list.getFirst();
    }

    // ---------- Negative Scenarios ----------

    /**
     * Missing ctPriceType (null NamedRef) -> should fail in validator (success=false).
     */
    public static void createWithNullCtPriceType(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        PriceTypeExpressionCreateDto bad = new PriceTypeExpressionCreateDto(
                null,                                  // invalid
                PriceTypeExpressionOperatorEnum.values()[0],
                BigDecimal.valueOf(1.0)
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    // ---------- Raw Request Helper ----------

    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              PriceTypeExpressionCreateDto dto) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }

    /**
     * Creates one expression, then attempts to create another with the same
     * (ctPriceTypeId, operatorEnum). The second request must fail.
     */
    public static void createDuplicateShouldFail(MockMvc mockMvc,
                                                 ObjectMapper objectMapper,
                                                 String authHeader) throws Exception {

        // 1) Create base PriceType
        PriceTypeDto ct = PriceTypeTestHelper.createBase(mockMvc, objectMapper, authHeader);

        // 2) Prepare payload
        PriceTypeExpressionCreateDto payload = new PriceTypeExpressionCreateDto(
                ct.id(),
                PriceTypeExpressionOperatorEnum.MULTIPLICATION,
                BigDecimal.valueOf(2.0)
        );

        // 3) First create -> must succeed
        performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        // 4) Second create with SAME ctPriceType + operator -> must fail
        performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.message").exists());
    }
}