package vasp.backend.integration.expense.subGroup;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.expense.ExpenseMainGroupDto;
import vasp.backend.dto.expense.ExpenseSubGroupCreateDto;
import vasp.backend.dto.expense.ExpenseSubGroupDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupCreateDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupDto;
import vasp.backend.entities.ExpenseMainGroup;
import vasp.backend.integration.expense.mainGroup.ExpenseMainGroupTestHelper;
import vasp.backend.integration.stock.mainGroup.StockMainGroupTestHelper;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ExpenseSubGroupTestHelper {



    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //create first main group
        ExpenseMainGroupDto expMainGroup  =  ExpenseMainGroupTestHelper.getRandomFirst(mockMvc, objectMapper, authHeader);
        //create sub group
        ExpenseSubGroupCreateDto singleStringRequestDTo = new ExpenseSubGroupCreateDto("Test Sub Group",expMainGroup.id());

        mockMvc.perform(post("/api/expense/sub-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void testNullMainGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //create sub group
        ExpenseSubGroupCreateDto singleStringRequestDTo = new ExpenseSubGroupCreateDto("Test Sub Group",null);

        mockMvc.perform(post("/api/expense/sub-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static ExpenseSubGroupDto getRandomFirst(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
       //ensure at least one sub group exists
        create(mockMvc, objectMapper, authHeader);
        //get main group list
        String json = mockMvc.perform(post("/api/expense/sub-group/list")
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

        List<ExpenseSubGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<>() {
                }
        );

        return list.getFirst();
    }



}
