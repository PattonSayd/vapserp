package vasp.backend.integration.customerTest.addressTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.customer.address.AddressCreateStandaloneDto;
import vasp.backend.dto.customer.address.AddressDto;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.integration.customerTest.CustomerTestHelper;

import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Helper for /api/address endpoints.
 * Uses standalone create (requires an existing customer).
 */
public final class AddressTestHelper {

    private AddressTestHelper() {
    }

    private static final String BASE = "/api/address";

    // ---------- Happy Path ----------

    /**
     * Creates a valid Address for a real customer and asserts success.
     */
    public static AddressDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Dependency: create a minimal valid customer and use its ID
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader);

        AddressCreateStandaloneDto payload = new AddressCreateStandaloneDto(
                "221B Baker Street, London",
                null,        // countryId
                null,        // cityId
                null,        // districtId
                "Baker Street",
                "221B",
                "51.5237",
                "-0.1585",
                "NW1",
                null,        // storeBranchId
                customer.id() // required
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
     * Ensures at least one address exists, lists all, returns the first.
     */
    public static AddressDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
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
        List<AddressDto> list = objectMapper.readValue(objectMapper.treeAsTokens(content), new TypeReference<>() {
        });
        return list.getFirst();
    }

    // ---------- Negative Scenarios ----------

    /**
     * customerId is null -> @NotEmptyOrNull violation on AddressCreateStandaloneDto.customerId expected.
     */
    public static void createWithNullCustomer(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        AddressCreateStandaloneDto bad = new AddressCreateStandaloneDto(
                "Some Address",
                null, null, null,
                "Some Street",
                "1",
                null, null, null,
                null,
                null // invalid
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * address is empty -> @NotEmptyOrNull violation expected.
     */
    public static void createWithEmptyAddress(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CustomerDto customer = CustomerTestHelper.create(mockMvc, objectMapper, authHeader);

        AddressCreateStandaloneDto bad = new AddressCreateStandaloneDto(
                "",   // invalid
                null, null, null,
                "Street OK",
                "10",
                null, null, null,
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
                                              AddressCreateStandaloneDto dto) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }
}