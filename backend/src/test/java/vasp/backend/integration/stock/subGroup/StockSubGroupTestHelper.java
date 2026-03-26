package vasp.backend.integration.stock.subGroup;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.stock.subGroup.StockSubGroupCreateDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupDto;
import vasp.backend.integration.stock.mainGroup.StockMainGroupTestHelper;

import java.util.List;
import java.util.Locale;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class StockSubGroupTestHelper  {



    public static void createSubGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        //create first main group
        UUID mainGroupId  =  StockMainGroupTestHelper.createAndGetMainGroupId(mockMvc, objectMapper, authHeader);
        //create sub group
        var randomNumber = faker.number().numberBetween(1, 555);
        //create sub group
        StockSubGroupCreateDto singleStringRequestDTo = new StockSubGroupCreateDto(mainGroupId,faker.cat().name()+randomNumber);

        //perform create request
        mockMvc.perform(post("/api/stock/sub-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void createSubGroupWithDuplicateMainGroupName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        //create first main group
        UUID mainGroupId  =  StockMainGroupTestHelper.createAndGetMainGroupId(mockMvc, objectMapper, authHeader);
        //create sub group
        var randomNumber = faker.number().numberBetween(1, 555);
        //create sub group
        StockSubGroupCreateDto singleStringRequestDTo = new StockSubGroupCreateDto(mainGroupId,faker.cat().name()+randomNumber);
        //perform create request
        mockMvc.perform(post("/api/stock/sub-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        mockMvc.perform(post("/api/stock/sub-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }


    public static void testNullMainGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //create sub group
        StockSubGroupCreateDto singleStringRequestDTo = new StockSubGroupCreateDto(null,"Test Sub Group");

        mockMvc.perform(post("/api/stock/sub-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(singleStringRequestDTo)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static StockSubGroupDto getRandomSubSubGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
       //ensure at least one sub group exists
        createSubGroup(mockMvc, objectMapper, authHeader);
        //get main group list
        String json = mockMvc.perform(post("/api/stock/sub-group/list")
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

        List<StockSubGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<StockSubGroupDto>>() {}
        );

        return list.getFirst();
    }



}
