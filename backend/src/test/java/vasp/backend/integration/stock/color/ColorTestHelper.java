package vasp.backend.integration.stock.color;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.stock.StockListDto;
import vasp.backend.dto.stock.color.ColorCreateDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.integration.common.SearchRequestBuilderTest;

import java.util.List;
import java.util.Locale;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ColorTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        var randomNumber = faker.number().numberBetween(1, 555);
        //create dto
        ColorCreateDto dto = new ColorCreateDto(faker.commerce().color()+randomNumber, "#FF0000");
        //perform create request
        mockMvc.perform(post("/api/color")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }


    public static void createDuplicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        var randomNumber = faker.number().numberBetween(1, 555);
        //create dto
        ColorCreateDto dto = new ColorCreateDto(faker.commerce().color()+randomNumber, "#FF0000");
        //perform create request
        mockMvc.perform(post("/api/color")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        //perform create request
        mockMvc.perform(post("/api/color")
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
                .andExpect(jsonPath("$.error.instance").value("/api/color"))
                .andExpect(jsonPath("$.error.timestamp").exists());
    }

    public static ColorDto getRandomColor(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //ensure at least one color exists
        create(mockMvc, objectMapper, authHeader);
        //fetch list of colors
        String json = mockMvc.perform(post("/api/color/list")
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
        //convert to list of ColorDto
        List<ColorDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ColorDto>>() {}
        );
        //return first color from the list
        return list.getFirst();
    }

    public static ColorDto filterColor(  List<SearchRequestDto> filters,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //build pagination and filter
        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);
        //then get list and return first item
        String json = mockMvc.perform(post("/api/color/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(filter)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.content.length()", Matchers.equalTo(1)))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse json
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert to list
        return  objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ColorDto>>() {}
        ).getFirst();
    }




    public static  List<ColorDto> createColorsFromList(List<String> colorNames,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        colorNames.forEach(name -> {
                   ColorCreateDto dto = new ColorCreateDto(name, "#FF0000");

            try {
                mockMvc.perform(
                         post("/api/color")
                                 .header("Authorization", authHeader)
                                 .contentType(MediaType.APPLICATION_JSON)
                                 .content(objectMapper.writeValueAsString(dto))
                 )
                 .andDo(print())
                 .andExpect(status().isOk())
                 .andExpect(jsonPath("$.success").value(true));
            } catch (Exception e) {
                throw new RuntimeException(e);
            }

        });

        //fetch list of colors
        String json = mockMvc.perform(post("/api/color/list")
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
        //convert to list of ColorDto
        return  objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ColorDto>>() {}
        );
    }
}
