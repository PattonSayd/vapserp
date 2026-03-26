package vasp.backend.integration.stock.brand;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.brand.StockBrandDto;
import vasp.backend.dto.warehouse.WarehouseDto;

import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class BrandTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Generate random brand name
        Faker faker = new Faker();
        //create brand
        SingleStringRequestDTo dto = new SingleStringRequestDTo(faker.company().name());
        //perform create brand request
        mockMvc.perform(post("/api/stock/brand")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void createDuplicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Generate random brand name
        Faker faker = new Faker();
        //create brand
        SingleStringRequestDTo dto = new SingleStringRequestDTo(faker.company().name());
        //perform create brand request
        mockMvc.perform(post("/api/stock/brand")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        mockMvc.perform(post("/api/stock/brand")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static StockBrandDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //ensure at least one brand exists
        create(mockMvc, objectMapper, authHeader);
        //get brand list
        String json = mockMvc.perform(post("/api/stock/brand/list")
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
        //parse response
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert to list
        List<StockBrandDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<StockBrandDto>>() {}
        );
       //return first brand
        return list.getFirst();
    }

}
