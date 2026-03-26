package vasp.backend.integration.stock.color;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.common.SingleStringRequestDTo;

import vasp.backend.dto.stock.color.ColorGroupDetailDto;
import vasp.backend.dto.stock.color.ColorGroupDto;
import vasp.backend.integration.common.SearchRequestBuilderTest;


import java.util.List;
import java.util.Locale;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ColorGroupTestHelper {

    public static void create(String colorGroupName,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {


        SingleStringRequestDTo dto = new SingleStringRequestDTo( colorGroupName);

        mockMvc.perform(post("/api/color-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void createDuplicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        SingleStringRequestDTo dto = new SingleStringRequestDTo( "Color Group");

        create("Color Group",mockMvc, objectMapper, authHeader);

        mockMvc.perform(post("/api/color-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data").isEmpty())
                .andExpect(jsonPath("$.error").exists())
                .andExpect(jsonPath("$.error.code").value("4006"))
                .andExpect(jsonPath("$.error.details").isArray())
                .andExpect(jsonPath("$.error.instance").value("/api/color-group"));
    }


    public static ColorGroupDetailDto getByColorGroupIdTest(UUID colorGroupId,
                                                            MockMvc mockMvc,
                                                            ObjectMapper objectMapper,
                                                            String authHeader) throws Exception {

        String json = mockMvc.perform(MockMvcRequestBuilders.get("/api/color-group-details/getByColorGroupId/"+colorGroupId)
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        // Parse JSON
        JsonNode root = objectMapper.readTree(json);
        JsonNode dataNode = root.path("data");

        // ✅ If the endpoint returns a single object
        return objectMapper.treeToValue(dataNode, ColorGroupDetailDto.class);
    }


    public static void validateWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        SingleStringRequestDTo dto = new SingleStringRequestDTo( null);

        mockMvc.perform(post("/api/color-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    /**
     * Creates a random ColorGroup and retrieves it
     * @param mockMvc MockMvc instance
     * @param objectMapper ObjectMapper instance
     * @param authHeader Authorization header
     * @return Random ColorGroupDto
     * @throws Exception in case of errors
     */
    public static ColorGroupDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //Generate random color group to ensure at least one exists
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        var randomNumber = faker.number().numberBetween(1, 555);
        //generate random color group name
        String colorGroupName = faker.color().name()+randomNumber;
        //create a color group first
        create(colorGroupName,mockMvc, objectMapper, authHeader);

        List<SearchRequestDto> filters = List.of(
                new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, colorGroupName)
        );
        //build pagination and filter
        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);
        //then get list and return first item
        String json = mockMvc.perform(post("/api/color-group/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(filter)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.content.length()", Matchers.greaterThan(0)))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse json
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert to list
        List<ColorGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ColorGroupDto>>() {}
        );
        //return first item
        return list.getFirst();
    }

}
