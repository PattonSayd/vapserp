package vasp.backend.integration.stock.mainGroup;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class StockMainGroupTestHelper {


    public static UUID createAndGetMainGroupId(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        return getMainGroupList(mockMvc, objectMapper, authHeader).id();
    }

    public static void createMainGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        Faker faker = new Faker();

        SingleStringRequestDTo singleStringRequestDTo = new SingleStringRequestDTo(faker.commerce().promotionCode());

        mockMvc.perform(post("/api/stock/main-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(singleStringRequestDTo.name()));
    }

    public static void createDuplicateMainGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        Faker faker = new Faker();

        SingleStringRequestDTo singleStringRequestDTo = new SingleStringRequestDTo(faker.commerce().promotionCode());

        mockMvc.perform(post("/api/stock/main-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(singleStringRequestDTo.name()));

        mockMvc.perform(post("/api/stock/main-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }



    public static StockMainGroupDto getMainGroupList(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        createMainGroup(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post("/api/stock/main-group/list")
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

        List<StockMainGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<StockMainGroupDto>>() {}
        );

        return list.getFirst();
    }

}
