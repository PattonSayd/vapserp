package vasp.backend.integration.stock.category;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.StockCategoryDto;
import vasp.backend.dto.warehouse.WarehouseDto;

import java.util.List;
import java.util.Locale;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class StockCategoryTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //create category

        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        var randomNumber = faker.number().numberBetween(1, 555);

        SingleStringRequestDTo singleStringRequestDTo = new SingleStringRequestDTo(faker.name().firstName() + randomNumber);
        //perform create request
        mockMvc.perform(post("/api/stock/category")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static StockCategoryDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //ensure at least one category exists
        create(mockMvc, objectMapper, authHeader);
        //get category list
        String json = mockMvc.perform(post("/api/stock/category/list")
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

        List<StockCategoryDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<StockCategoryDto>>() {}
        );

        return list.getFirst();
    }

}
