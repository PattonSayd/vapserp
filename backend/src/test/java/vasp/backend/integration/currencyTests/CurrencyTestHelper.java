package vasp.backend.integration.currencyTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;

import java.math.BigDecimal;
import java.util.List;
import java.util.Random;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import vasp.backend.dto.currency.CurrencyCreateDto;
import vasp.backend.dto.currency.CurrencyDto;
import vasp.backend.dto.currency.CurrencyUpdateDto;

public final class CurrencyTestHelper {

    private CurrencyTestHelper() { /* util class */ }

    private static final String BASE = "/api/currency";
    private static final Random RND = new Random();

    public static CurrencyDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CurrencyCreateDto payload = buildValidCreateDto();
        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.code").value(payload.code()))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode root = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(root), new TypeReference<>() {
        });
    }

    public static CurrencyDto getRandomFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post(BASE + "/list")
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

        JsonNode content = objectMapper.readTree(json).path("data").path("content");
        List<CurrencyDto> list = objectMapper.readValue(objectMapper.treeAsTokens(content), new TypeReference<>() {
        });
        return list.getFirst();
    }

    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              CurrencyCreateDto payload) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(payload)));
    }

    public static ResultActions performPatch(MockMvc mockMvc,
                                             ObjectMapper objectMapper,
                                             String authHeader,
                                             UUID id,
                                             CurrencyUpdateDto patchDto) throws Exception {
        return mockMvc.perform(patch(BASE + "/{id}", id)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(patchDto)));
    }


    public static void updateNameOnly(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CurrencyDto existing = create(mockMvc, objectMapper, authHeader);

        CurrencyUpdateDto patch = new CurrencyUpdateDto(
                JsonNullable.undefined(),
                JsonNullable.of("Patched Name"),
                JsonNullable.undefined(),
                JsonNullable.undefined()
        );

        performPatch(mockMvc, objectMapper, authHeader, existing.id(), patch)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data").value("Currency updated successfully"));
    }

    public static void updateSymbolAndRate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CurrencyDto existing = create(mockMvc, objectMapper, authHeader);

        CurrencyUpdateDto patch = new CurrencyUpdateDto(
                JsonNullable.undefined(),
                JsonNullable.undefined(),
                JsonNullable.of("₺SYM"),
                JsonNullable.of(new BigDecimal("1.2345"))
        );

        performPatch(mockMvc, objectMapper, authHeader, existing.id(), patch)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    /**
     * code uzunluğu 3 deyil → @Size(min=3,max=3), success=false
     */
    public static void createWithInvalidCodeLength(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CurrencyCreateDto bad = new CurrencyCreateDto(
                "AB",
                "Invalid Code Length",
                "SYM",
                new BigDecimal("1.0")
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * name boş → @NotEmptyOrNull ve @Size(min=3)
     */
    public static void createWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CurrencyCreateDto bad = new CurrencyCreateDto(
                "XYZ",
                "",
                "SYM",
                new BigDecimal("1.0")
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * exchangeRateToBase null → @NotNull
     */
    public static void createWithNullExchangeRate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CurrencyCreateDto bad = new CurrencyCreateDto(
                "USD",
                "US Dollar",
                "$",
                null
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }


    public static CurrencyCreateDto buildValidCreateDto() {
        String code = randomAlpha3();
        return new CurrencyCreateDto(
                code,
                "Test Currency " + code,
                "SYM",
                new BigDecimal("1.0000")
        );
    }

    private static String randomAlpha3() {
        char a = (char) ('A' + RND.nextInt(26));
        char b = (char) ('A' + RND.nextInt(26));
        char c = (char) ('A' + RND.nextInt(26));
        return new String(new char[]{a, b, c});
    }
}