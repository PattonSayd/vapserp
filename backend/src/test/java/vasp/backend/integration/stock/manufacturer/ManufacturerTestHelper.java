package vasp.backend.integration.stock.manufacturer;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.manufacturer.ManufacturerDto;
import vasp.backend.dto.warehouse.WarehouseDto;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ManufacturerTestHelper {



    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Generate random manufacturer name
        Faker faker = new Faker();
        var randomNumber = faker.number().numberBetween(1, 555);
        SingleStringRequestDTo singleStringRequestDTo = new SingleStringRequestDTo(faker.commerce().department()+randomNumber);

        mockMvc.perform(post("/api/stock/manufacturer")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void createDuplicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Generate random manufacturer name
        Faker faker = new Faker();
        var randomNumber = faker.number().numberBetween(1, 555);
        SingleStringRequestDTo singleStringRequestDTo = new SingleStringRequestDTo(faker.commerce().department()+randomNumber);

        mockMvc.perform(post("/api/stock/manufacturer")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        mockMvc.perform(post("/api/stock/manufacturer")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static ManufacturerDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post("/api/stock/manufacturer/list")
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

        List<ManufacturerDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ManufacturerDto>>() {}
        );

        return list.getFirst();
    }

}
