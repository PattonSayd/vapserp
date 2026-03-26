package vasp.backend.integration.bankAccount;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.BankAccountDto;
import vasp.backend.dto.common.SingleStringRequestDTo;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * Integration test helper for /api/bank-account endpoints.
 */
public final class BankAccountTestHelper {

    private static final String BASE = "/api/bank-account";

    private BankAccountTestHelper() { /* util class */ }

    /**
     * Creates a new Bank Account and asserts success.
     */
    public static BankAccountDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        SingleStringRequestDTo payload = new SingleStringRequestDTo(randomName());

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
     * Lists all Bank Accounts and returns the first one.
     */
    public static BankAccountDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Ensure at least one exists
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
        List<BankAccountDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<>() {
                }
        );

        return list.getFirst();
    }

    /**
     * Common POST request for creating a Bank Account.
     */
    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              SingleStringRequestDTo payload) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(payload)));
    }

    private static String randomName() {
        return "BankAccount" + "-" + UUID.randomUUID().toString().substring(0, 8);
    }
}