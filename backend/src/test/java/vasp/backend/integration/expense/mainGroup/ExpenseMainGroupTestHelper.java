package vasp.backend.integration.expense.mainGroup;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.expense.ExpenseMainGroupDto;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;
import vasp.backend.entities.ExpenseMainGroup;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ExpenseMainGroupTestHelper {


    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        SingleStringRequestDTo singleStringRequestDTo = new SingleStringRequestDTo("Expense Main Group");

        mockMvc.perform(post("/api/expense/main-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    /**
     * Create and get first StockMainGroupDto
     */
    public static ExpenseMainGroupDto getRandomFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post("/api/expense/main-group/list")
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

        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");

        List<ExpenseMainGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ExpenseMainGroupDto>>() {}
        );

        return list.getFirst();
    }

}
