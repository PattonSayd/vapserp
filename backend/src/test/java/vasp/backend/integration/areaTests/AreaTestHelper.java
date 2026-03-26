package vasp.backend.integration.areaTests;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.area.AreaCreateDto;
import vasp.backend.dto.area.AreaDto;
import vasp.backend.enums.AreaType;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

public class AreaTestHelper {
    private static final String BASE = "/api/area";

    public static UUID createAndGetAreaId(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        createArea(mockMvc, objectMapper, authHeader);
        return getFirstArea(mockMvc, objectMapper, authHeader).id();
    }

    public static void createArea(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        String suffix = UUID.randomUUID().toString().substring(0, 8);

        AreaCreateDto req = new AreaCreateDto(
                null,
                "CODE-" + suffix,
                "Test Area " + suffix,
                AreaType.values()[0],
                "Test description"
        );

        mockMvc.perform(post(BASE)
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(req)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static AreaDto getFirstArea(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        String json = mockMvc.perform(post(BASE + "/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}")) // boş PaginationAndFilter
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.content.length()", Matchers.greaterThan(0)))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");

        List<AreaDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<AreaDto>>() {
                }
        );

        return list.getFirst();
    }


    public static void createAreaWithEmptyName(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        String suffix = UUID.randomUUID().toString().substring(0, 8);

        AreaCreateDto badReq = new AreaCreateDto(
                null,
                "CODE-" + suffix,
                "", // @NotEmptyOrNull
                AreaType.values()[0],
                "desc"
        );

        mockMvc.perform(post(BASE)
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(badReq)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static void createAreaWithEmptyCode(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        String suffix = UUID.randomUUID().toString().substring(0, 8);

        AreaCreateDto badReq = new AreaCreateDto(
                null,
                "", // @NotEmptyOrNull
                "Test Area " + suffix,
                AreaType.values()[0],
                "desc"
        );

        mockMvc.perform(post(BASE)
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(badReq)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static void createAreaWithNullAreaType(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        String suffix = UUID.randomUUID().toString().substring(0, 8);

        AreaCreateDto badReq = new AreaCreateDto(
                null,
                "CODE-" + suffix,
                "Test Area " + suffix,
                null, // @NotNull
                "desc"
        );

        mockMvc.perform(post(BASE)
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(badReq)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }

    public static void createAreaWithParent(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        createArea(mockMvc, objectMapper, authHeader);
        AreaDto parent = getFirstArea(mockMvc, objectMapper, authHeader);

        String suffix = UUID.randomUUID().toString().substring(0, 8);
        AreaCreateDto child = new AreaCreateDto(
                parent.id(),
                "CODE-CH-" + suffix,
                "Child Area " + suffix,
                AreaType.values()[0],
                "child desc"
        );

        mockMvc.perform(post(BASE)
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(child)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.name").value(child.name()))
                .andExpect(jsonPath("$.data.code").value(child.code()));
    }
}
