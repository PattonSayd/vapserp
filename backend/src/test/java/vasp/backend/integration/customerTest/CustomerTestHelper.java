package vasp.backend.integration.customerTest;


import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.currency.CurrencyDto;
import vasp.backend.dto.customer.customer.CustomerCreateDto;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.customer.customer.CustomerListDto;
import vasp.backend.integration.currencyTests.CurrencyTest;
import vasp.backend.integration.currencyTests.CurrencyTestHelper;

import java.util.List;
import java.util.Random;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Helper for /api/customer endpoints (create, list).
 * Uses a minimal valid Customer payload.
 */
public final class CustomerTestHelper {

    private CustomerTestHelper() {
    }

    private static final String BASE = "/api/customer";
    private static final Random RND = new Random();

    // ---------- Happy Path ----------


    public static void createWithNullCurrency(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        CustomerCreateDto payload = buildMinimalCreateDto(null);

          performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }
    /**
     * Creates a minimal valid Customer and returns its DTO.
     */
    public static CustomerDto create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

         CurrencyDto currencyDto =  CurrencyTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader);

        CustomerCreateDto payload = buildMinimalCreateDto(currencyDto.id());

        String json = performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode data = objectMapper.readTree(json).path("data");
        return objectMapper.readValue(objectMapper.treeAsTokens(data), new TypeReference<>() {
        });
    }

    /**
     * Ensures at least one customer exists, lists all, returns the first element.
     */
    public static CustomerListDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Ensure there is at least one record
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
        List<CustomerListDto> list = objectMapper.readValue(objectMapper.treeAsTokens(content), new TypeReference<>() {
        });
        return list.getFirst();
    }

    // ---------- Negative Scenarios (create) ----------

    /**
     * code is empty -> @NotEmptyOrNull violation expected.
     */
    public static void createWithEmptyCode(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CustomerCreateDto bad = new CustomerCreateDto(
                "",                 // invalid
                "Name OK",
                null,
                1,
                1,
                null,
                false,
                null,
                null,
                null,
                null,
                null,
                null,
                null,
                null,
                null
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
        CustomerCreateDto bad = new CustomerCreateDto(
                randomCode(),
                "",
                null,
                1,
                1,
                null,
                false,
                null,
                null,
                null,
                null,
                null,
                null,
                null,
                null,
                null
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * partyType is null -> @NotNull violation expected.
     */
    public static void createWithNullPartyType(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        CustomerCreateDto bad = new CustomerCreateDto(
                randomCode(),
                "Valid Name",
                null,
                null,           // invalid
                1,
                null,
                false,
                null,
                null,
                null,
                null,
                null,
                null,
                null,
                null,
                null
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
                                              CustomerCreateDto dto) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }

    // ---------- Payload Builders ----------

    /**
     * Minimal valid payload (no branches/addresses).
     */
    public static CustomerCreateDto buildMinimalCreateDto(UUID currencyId) {
        String code = randomCode();


        return new CustomerCreateDto(
                code,
                "Test Customer " + code,
                null,          // tin
                1,             // partyType
                1,             // businessType
                currencyId,          // currencyId
                false,         // chainOfStores
                null,          // branches
                null,          // representativeId
                null,          // mainGroupId
                null,          // subGroupId
                null,          // regionId
                null,          // priceTypeId
                null,          // omvTaxTypeId
                null,          // addresses
                null           // additionalDetails
        );
    }

    private static String randomCode() {
        return "C" + (10000 + RND.nextInt(90000));
    }
}