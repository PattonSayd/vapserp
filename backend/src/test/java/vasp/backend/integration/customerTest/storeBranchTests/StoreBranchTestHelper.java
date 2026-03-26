package vasp.backend.integration.customerTest.storeBranchTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchCreateDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchDto;
import vasp.backend.integration.customerTest.CustomerTestHelper;

import java.util.List;
import java.util.Random;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Helper for /api/store-branch endpoints.
 * Creates a customer first (dependency), then creates a branch.
 */
public final class StoreBranchTestHelper {

    private StoreBranchTestHelper() {
    }

    private static final String BASE = "/api/customer/store-branch";
    private static final Random RND = new Random();

    // ---------- Happy Path ----------

    /**
     * Creates a valid Store Branch (with a real customer) and asserts success.
     */
    public static StoreBranchDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Dependency: create a minimal valid customer and use its ID
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader);

        StoreBranchCreateDto payload = new StoreBranchCreateDto(
                randomCode(),
                "Test Branch",
                null,                // tin
                null,                // representativeId
                null,                // regionId
                customer.id()        // customerId (required by your service)
        );

        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.customer.id").value(customer.id().toString()))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(data), new TypeReference<>() {
        });
    }

    /**
     * Ensures at least one branch exists, lists all, returns the first element.
     */
    public static StoreBranchDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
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
        List<StoreBranchDto> list = objectMapper.readValue(objectMapper.treeAsTokens(content), new TypeReference<>() {
        });
        return list.getFirst();
    }

    // ---------- Negative Scenarios ----------

    /**
     * code is null -> @NotNull violation expected.
     */
    public static void createWithNullCode(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        var customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader);

        StoreBranchCreateDto bad = new StoreBranchCreateDto(
                null,               // invalid
                "Name OK",
                null,
                null,
                null,
                customer.id()
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * name is empty -> @NotEmptyOrNull violation expected.
     */
    public static void createWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        var customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader);

        StoreBranchCreateDto bad = new StoreBranchCreateDto(
                randomCode(),
                "",                 // invalid
                null,
                null,
                null,
                customer.id()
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
                                              StoreBranchCreateDto dto) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }

    private static String randomCode() {
        return "B" + (10000 + RND.nextInt(90000));
    }
}