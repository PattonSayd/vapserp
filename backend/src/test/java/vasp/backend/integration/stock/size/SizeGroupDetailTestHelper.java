package vasp.backend.integration.stock.size;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.stock.color.ColorCreateDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.color.ColorGroupDetailCreateDto;
import vasp.backend.dto.stock.color.ColorGroupDto;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.dto.stock.size.SizeGroupDetailCreateDto;
import vasp.backend.dto.stock.size.SizeGroupDetailDto;
import vasp.backend.dto.stock.size.SizeGroupDto;
import vasp.backend.integration.stock.color.ColorGroupTestHelper;
import vasp.backend.integration.stock.color.ColorTestHelper;

import java.util.List;
import java.util.Locale;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class SizeGroupDetailTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        SizeGroupDto sizeGroupDto =  SizeGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        SizeDto sizeDto = SizeTestHelper.getRandomData(mockMvc, objectMapper, authHeader);

        SizeGroupDetailCreateDto dto = new SizeGroupDetailCreateDto( sizeGroupDto.id(),List.of(sizeDto.id()));

        mockMvc.perform(post("/api/stock/size-group-detail")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }


    public static SizeGroupDto createSizeGroupWithSizes(List<String> SizeNameList, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //Creating Size group
        SizeGroupDto  SizeGroupDto = SizeGroupTestHelper.getRandom(mockMvc, objectMapper, authHeader);
        //Creating Size
        List<SizeDto> sizeDtos = SizeTestHelper.createSizesByList(SizeNameList,mockMvc, objectMapper, authHeader);

        List<UUID> SizeIds = sizeDtos.stream().map(SizeDto::id).toList();
        //create Size group detail
        SizeGroupDetailCreateDto dto = new SizeGroupDetailCreateDto( SizeGroupDto.id(),SizeIds);
        //Performing create request
        mockMvc.perform(post("/api/stock/size-group-detail")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(dto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        return  SizeGroupDto;
    }


    public static SizeGroupDetailDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post("/api/stock/size-group-detail/list")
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

        List<SizeGroupDetailDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<SizeGroupDetailDto>>() {}
        );

        return list.getFirst();
    }
}
