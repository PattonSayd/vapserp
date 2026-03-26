package vasp.backend.integration.priceTypeTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.price.PriceTypeCreateDto;
import vasp.backend.dto.price.PriceTypeDto;
import vasp.backend.dto.price.PriceTypeExpressionCreateDto;
import vasp.backend.enums.PriceCalculationType;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Random;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Helper for /api/price-type endpoints (create, list, is-expired).
 * Follows StockTestHelper pattern.
 */
public final class PriceTypeTestHelper {

    private PriceTypeTestHelper() { /* utility class */ }

    private static final String BASE = "/api/price/price-type";
    private static final Random RND = new Random();

    // ---------- Happy Path ----------

    /**
     * Creates a "base" PriceType WITHOUT expression (to be referenced by others).
     */
    public static PriceTypeDto createBase(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        PriceTypeCreateDto payload = new PriceTypeCreateDto(
                randomName("BASE"),
                null,                                   // no expiration
                false,
                PriceCalculationType.MANUAL,       // pick a valid enum
                null                                    // no expression
        );

        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(payload.name()))
                .andReturn().getResponse().getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(data), new TypeReference<>() {
        });
    }

    /**
     * Creates a PriceType WITH an expression that references an existing ct price type.
     */
    public static PriceTypeDto createWithExpression(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // dependency: a base price type that expression will reference
        PriceTypeDto ct = createBase(mockMvc, objectMapper, authHeader);

        PriceTypeCreateDto payload = new PriceTypeCreateDto(
                randomName("PT"),
                Instant.now().plus(30, ChronoUnit.DAYS),
                true,
                PriceCalculationType.FORMULA,
                new PriceTypeExpressionCreateDto(
                        ct.id(),
                        PriceTypeExpressionOperatorEnum.ADDITION,
                        BigDecimal.valueOf(5.0)
                )
        );

        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(payload.name()))
                .andExpect(jsonPath("$.data.expression.ctPriceType.id").value(ct.id().toString()))
                .andReturn().getResponse().getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(data), new TypeReference<>() {
        });
    }

    /**
     * Lists price types and returns the first item (ensures at least one exists).
     */
    public static PriceTypeDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        createBase(mockMvc, objectMapper, authHeader);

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
        List<PriceTypeDto> list = objectMapper.readValue(objectMapper.treeAsTokens(content), new TypeReference<>() {
        });
        return list.getFirst();
    }

    /**
     * Calls GET /is-expired/{id} and returns the boolean result.
     */
    public static void isExpired(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader, UUID id) throws Exception {
        String json = mockMvc.perform(get(BASE + "/is-expired/{id}", id)
                        .header("Authorization", authHeader)
                        .accept(MediaType.APPLICATION_JSON))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn().getResponse().getContentAsString();

        objectMapper.readTree(json).path("data").asBoolean();
    }

    // ---------- Negative Scenarios (create) ----------

    /**
     * name empty -> @NotEmptyOrNull on PriceTypeCreateDto.name should fail (success=false).
     */
    public static void createWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        PriceTypeCreateDto bad = new PriceTypeCreateDto(
                "",                         // invalid
                null,
                false,
                PriceCalculationType.values()[0],
                null
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * expression present but missing required inner fields (ctPriceTypeId) -> expect validation fail.
     */
    public static void createWithInvalidExpression(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        PriceTypeExpressionCreateDto badExpr = new PriceTypeExpressionCreateDto(
                null,                                      // invalid
                PriceTypeExpressionOperatorEnum.values()[0],
                BigDecimal.valueOf(10.0)
        );
        PriceTypeCreateDto bad = new PriceTypeCreateDto(
                randomName("BAD"),
                null,
                false,
                PriceCalculationType.values()[0],
                badExpr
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
                                              PriceTypeCreateDto dto) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }

    // ---------- Utils ----------

    private static String randomName(String prefix) {
        return prefix + " " + (10000 + RND.nextInt(90000));
    }
}