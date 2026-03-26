package vasp.backend.integration.stock.size;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.color.ColorCreateDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.integration.common.SearchRequestBuilderTest;

import java.util.List;
import java.util.Locale;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class SizeTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        SingleStringRequestDTo dto = new SingleStringRequestDTo( "XXL");

        mockMvc.perform(post("/api/stock/size")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void createDuplicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        SingleStringRequestDTo dto = new SingleStringRequestDTo( "XXL");

        mockMvc.perform(post("/api/stock/size")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        //perform create request
        mockMvc.perform(post("/api/stock/size")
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
                .andExpect(jsonPath("$.error.instance").value("/api/stock/size"))
                .andExpect(jsonPath("$.error.timestamp").exists());
    }





    public static SizeDto getRandomData(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post("/api/stock/size/list")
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

        List<SizeDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<SizeDto>>() {}
        );

        return list.getFirst();
    }


    public static  List<SizeDto> createSizesByList(List<String> sizes, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        sizes.forEach(name -> {
            SingleStringRequestDTo dto = new SingleStringRequestDTo(name);

            try {
                mockMvc.perform(
                                post("/api/stock/size")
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

        //fetch list of sizes
        String json = mockMvc.perform(post("/api/stock/size/list")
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
        return objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<SizeDto>>() {
                }
        );

    }


    public static SizeDto filterSize(List<SearchRequestDto> filters, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //build pagination and filter
        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);
        //then get list and return first item
        String json = mockMvc.perform(post("/api/stock/size/list")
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
        return  objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<SizeDto>>() {}
        ).getFirst();
    }

}
