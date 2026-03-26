package vasp.backend.integration.stock.size;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.dto.stock.size.SizeGroupDetailCreateDto;
import vasp.backend.dto.stock.size.SizeGroupDto;

import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class SizeGroupTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        SingleStringRequestDTo dto = new SingleStringRequestDTo( "Size Group");

        mockMvc.perform(post("/api/stock/size-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }


    public static void createDuplicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        SingleStringRequestDTo dto = new SingleStringRequestDTo( "Size Group");

        mockMvc.perform(post("/api/stock/size-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        //perform create request
        mockMvc.perform(post("/api/stock/size-group")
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
                .andExpect(jsonPath("$.error.instance").value("/api/stock/size-group"))
                .andExpect(jsonPath("$.error.timestamp").exists());
    }


    public static void validateWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        SingleStringRequestDTo dto = new SingleStringRequestDTo( null);

        mockMvc.perform(post("/api/stock/size-group")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static SizeGroupDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        //create a color group first
        create(mockMvc, objectMapper, authHeader);
        //then get list and return first item
        String json = mockMvc.perform(post("/api/stock/size-group/list")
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
        //parse json
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert to list
        List<SizeGroupDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<SizeGroupDto>>() {}
        );
        //return first item
        return list.getFirst();
    }

}
