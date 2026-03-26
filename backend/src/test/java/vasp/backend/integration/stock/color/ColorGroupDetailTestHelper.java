package vasp.backend.integration.stock.color;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.color.ColorGroupDetailCreateDto;
import vasp.backend.dto.stock.color.ColorGroupDetailDto;
import vasp.backend.dto.stock.color.ColorGroupDto;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ColorGroupDetailTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //Creating color group
        ColorGroupDto colorGroupDto =  ColorGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        ColorDto colorDto = ColorTestHelper.getRandomColor(mockMvc, objectMapper, authHeader);
        //create color group detail
        ColorGroupDetailCreateDto dto = new ColorGroupDetailCreateDto( colorGroupDto.id(),List.of(colorDto.id()));
        //Performing create request
        mockMvc.perform(post("/api/color-group-details")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void createColorGroupWithDuplicateColor(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //Creating color group
        ColorGroupDto colorGroupDto =  ColorGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        ColorDto colorDto = ColorTestHelper.getRandomColor(mockMvc, objectMapper, authHeader);
        //create color group detail
        ColorGroupDetailCreateDto dto = new ColorGroupDetailCreateDto( colorGroupDto.id(),List.of(colorDto.id(),colorDto.id()));
        //Performing create request
        mockMvc.perform(post("/api/color-group-details")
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
                .andExpect(jsonPath("$.error.instance").value("/api/color-group-details"))
                .andExpect(jsonPath("$.error.timestamp").exists());;
    }

    public static ColorGroupDto createColorGroupDetailAndReturnColorGroup(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //Creating color group
        ColorGroupDto  colorGroupDto = ColorGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        //Creating color
        ColorDto colorDto = ColorTestHelper.getRandomColor(mockMvc, objectMapper, authHeader);
        //create color group detail
        ColorGroupDetailCreateDto dto = new ColorGroupDetailCreateDto( colorGroupDto.id(),List.of(colorDto.id()));
        //Performing create request
        mockMvc.perform(post("/api/color-group-details")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        return  colorGroupDto;
    }

    public static ColorGroupDto createColorGroupWithColors(List<String> colorNameList,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //Creating color group
        ColorGroupDto  colorGroupDto = ColorGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        //Creating color
        List<ColorDto> colorDto = ColorTestHelper.createColorsFromList(colorNameList,mockMvc, objectMapper, authHeader);

        List<UUID> colorIds = colorDto.stream().map(ColorDto::id).toList();

        //create color group detail
        ColorGroupDetailCreateDto dto = new ColorGroupDetailCreateDto( colorGroupDto.id(),colorIds);
        //Performing create request
        mockMvc.perform(post("/api/color-group-details")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        return  colorGroupDto;
    }

    public static ColorGroupDetailDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //ensure at least one color group detail exists
        create(mockMvc, objectMapper, authHeader);
        //fetch list of color group details
        String json = mockMvc.perform(post("/api/color-group-details/list")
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
        //convert to list of ColorGroupDetailDto
        List<ColorGroupDetailDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<ColorGroupDetailDto>>() {}
        );
        //return first color group detail from the list
        return list.getFirst();
    }
}
