package vasp.backend.integration.customerTest.subGroupTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupCreateDto;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupDto;
import vasp.backend.integration.customerTest.mainGroupTests.CustomerMainGroupTestHelper;

import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Utility test helper for /api/customer/sub-group endpoints.
 * Follows the same structure and expectations as StockTestHelper & CustomerMainGroupTestHelper.
 */
public final class CustomerSubGroupTestHelper {

    private CustomerSubGroupTestHelper() { /* utility class */ }

    private static final String BASE = "/api/customer/sub-group";

    // ---------- Happy Path ----------

    /**
     * Creates a valid Customer SubGroup and asserts success.
     * Requires an existing CustomerMainGroup (its ID is fetched automatically).
     */
    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Create main group first (dependency)
        var mainGroup = CustomerMainGroupTestHelper.create(mockMvc, objectMapper, authHeader);

        CustomerSubGroupCreateDto payload = new CustomerSubGroupCreateDto(mainGroup.id(), "Test Customer SubGroup");

        performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(payload.name()))
                .andExpect(jsonPath("$.data.mainGroup.id").value(mainGroup.id().toString()))
                .andExpect(jsonPath("$.data.mainGroup.name").value(mainGroup.name()));
    }

    /**
     * Ensures at least one sub-group exists, lists them, and returns the first.
     */
    public static CustomerSubGroupDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Ensure one exists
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
        List<CustomerSubGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<>() {
                }
        );
        return list.getFirst();
    }

    // ---------- Negative Scenarios ----------

    /**
     * Attempts to create a Customer SubGroup with a null mainGroupId (should fail validation).
     */
    public static void createWithNullMainGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CustomerSubGroupCreateDto badPayload = new CustomerSubGroupCreateDto(null, "SubGroup Without MainGroup");

        performCreate(mockMvc, objectMapper, authHeader, badPayload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * Attempts to create a Customer SubGroup with an empty name (should fail validation).
     */
    public static void createWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        var mainGroup = CustomerMainGroupTestHelper.create(mockMvc, objectMapper, authHeader);

        CustomerSubGroupCreateDto badPayload = new CustomerSubGroupCreateDto(mainGroup.id(), "");

        performCreate(mockMvc, objectMapper, authHeader, badPayload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    // ---------- Request Helpers ----------

    /**
     * Performs a POST /api/customer/sub-group with the provided payload.
     */
    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              CustomerSubGroupCreateDto payload) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(payload)));
    }
}