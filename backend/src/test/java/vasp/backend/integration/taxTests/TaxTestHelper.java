package vasp.backend.integration.taxTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.tax.TaxCreateDto;
import vasp.backend.dto.tax.TaxDto;
import vasp.backend.enums.TaxTypeEnum;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * Integration test helper for /api/tax endpoints.
 */
public final class TaxTestHelper {

    private static final String BASE = "/api/tax";

    private TaxTestHelper() { /* util class */ }

    /**
     * Creates a new Tax entity and asserts success.
     */
    public static TaxDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        TaxCreateDto payload = new TaxCreateDto(randomName(), BigDecimal.valueOf(18.0), TaxTypeEnum.VAT);

        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(payload.name()))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(data), new TypeReference<>() {
        });
    }

    /**
     * Lists all taxes and returns the first one.
     */
    public static TaxDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // ensure at least one exists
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
        List<TaxDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<>() {
                }
        );

        return list.getFirst();
    }

    /**
     * Common POST request for /api/tax create endpoint.
     */
    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              TaxCreateDto payload) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(payload)));
    }

    private static String randomName() {
        return "Tax" + "-" + UUID.randomUUID().toString().substring(0, 8);
    }
}