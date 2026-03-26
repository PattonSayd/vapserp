package vasp.backend.integration.expense;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.expense.ExpenseCreateDto;
import vasp.backend.dto.expense.ExpenseDto;
import vasp.backend.dto.stock.unit.UnitDto;
import vasp.backend.integration.common.SearchRequestBuilderTest;
import vasp.backend.integration.stock.units.UnitTestHelper;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ExpenseTestHelper {


    public static UUID createAndGetMainGroupId(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        return getList(mockMvc, objectMapper, authHeader).id();
    }

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        Faker faker = new Faker();
        var material = faker.commerce().material();
        var randomNumber =  faker.number().numberBetween(10,100);


        // Unit
        UnitDto unit = UnitTestHelper.getRandom(mockMvc, objectMapper, authHeader);



        var expenseCreateDtoBuilder =  ExpenseCreateDto.builder()
                .code(material+randomNumber)
                .name(material+randomNumber).unitId(unit.id())
                .build();

        mockMvc.perform(post("/api/expense")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(expenseCreateDtoBuilder)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }


    public static void createWithNullUnit(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        Faker faker = new Faker();
        var material = faker.commerce().material();
        var randomNumber =  faker.number().numberBetween(10,100);

        var expenseCreateDtoBuilder =  ExpenseCreateDto.builder()
                .code(material+randomNumber)
                .name(material+randomNumber)
                .build();

        mockMvc.perform(post("/api/expense")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(expenseCreateDtoBuilder)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static ExpenseDto checkIfExist(String expenseName,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        List<SearchRequestDto> filters = List.of(
                new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, expenseName)
        );
        //build pagination and filter
        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);

        //perform list request
        String json = mockMvc.perform(post("/api/expense/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(filter)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        //Parse json
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");

        //Convert to list
        List<ExpenseDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ExpenseDto>>() {}
        );

        return list.getFirst();
    }

    //Method for check list and return first item
    public static ExpenseDto getList(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //Ensure at least one expense exists
        create(mockMvc, objectMapper, authHeader);
        //Get expense list
        String json = mockMvc.perform(post("/api/expense/list")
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

        //Parse json
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");

        //Convert to list
        List<ExpenseDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ExpenseDto>>() {}
        );

        //Return first item
        return list.getFirst();
    }

}
