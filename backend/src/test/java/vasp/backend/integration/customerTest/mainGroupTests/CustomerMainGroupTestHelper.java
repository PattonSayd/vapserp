package vasp.backend.integration.customerTest.mainGroupTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupCreateDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;

import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

public final class CustomerMainGroupTestHelper {

    private CustomerMainGroupTestHelper() { /* utility class */ }

    private static final String BASE = "/api/customer/main-group";

    // ---------- Happy Path ----------

    /**
     * Creates a valid Customer Main Group and asserts success.
     */
    public static CustomerMainGroupDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CustomerMainGroupCreateDto payload = new CustomerMainGroupCreateDto("Test Customer Main Group");

        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(payload.name()))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode dataNode = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(dataNode), new TypeReference<>() {
        });
    }

    /**
     * Ensures at least one Customer Main Group exists, lists all, and returns the first one.
     */
    public static CustomerMainGroupDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Ensure at least one record exists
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
        List<CustomerMainGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<>() {
                }
        );
        return list.getFirst();
    }

    // ---------- Negative Scenarios ----------

    /**
     * Attempts to create a Customer Main Group with an empty name (validation should fail).
     */
    public static void createWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CustomerMainGroupCreateDto badPayload = new CustomerMainGroupCreateDto("");

        performCreate(mockMvc, objectMapper, authHeader, badPayload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    // ---------- Request Helpers ----------

    /**
     * Performs a POST /api/customer/main-group request.
     */
    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              CustomerMainGroupCreateDto payload) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(payload)));
    }
}