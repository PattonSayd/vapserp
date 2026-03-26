package vasp.backend.integration.employeeTest;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.employee.EmployeeCreateDto;
import vasp.backend.dto.employee.EmployeeDto;

import java.util.List;
import java.util.Random;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Helper for /api/employee endpoints (create + list).
 * Mirrors the pattern used across your integration tests.
 */
public final class EmployeeTestHelper {

    private EmployeeTestHelper() { /* utility class */ }

    private static final String BASE = "/api/employee";
    private static final Random RND = new Random();

    // ---------- Happy Path ----------

    /**
     * Creates a valid Employee and asserts success; returns the created DTO.
     */
    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        EmployeeCreateDto payload = new EmployeeCreateDto(
                randomName()           // @NotEmptyOrNull
        );

        performCreate(mockMvc, objectMapper, authHeader, payload)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();
    }

    /**
     * Ensures at least one employee exists, lists them, and returns the first item.
     */
    public static EmployeeDto getFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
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
        List<EmployeeDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<>() {
                }
        );
        return list.getFirst();
    }

    // ---------- Negative Scenarios ----------

    /**
     * Attempts to create an employee with an empty name (validation should fail).
     */
    public static void createWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        EmployeeCreateDto bad = new EmployeeCreateDto(
                ""     // invalid
        );

        performCreate(mockMvc, objectMapper, authHeader, bad)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    // ---------- Raw Request Helper ----------

    /**
     * Performs POST /api/employee with the provided payload.
     */
    public static ResultActions performCreate(MockMvc mockMvc,
                                              ObjectMapper objectMapper,
                                              String authHeader,
                                              EmployeeCreateDto payload) throws Exception {
        return mockMvc.perform(post(BASE)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(payload)));
    }

    // ---------- Utils ----------

    private static String randomName() {
        return "Employee " + (10000 + RND.nextInt(90000));
    }
}
