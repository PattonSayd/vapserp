package vasp.backend.integration.stock.units;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.stock.unit.UnitCreateDto;
import vasp.backend.dto.stock.unit.UnitDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.enums.UnitTypeEnum;

import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class UnitTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //define payload
        Faker faker = new Faker();
        String randomUnit = faker.options().option("1 pcs", "1 unit", "1 piece", "1 Edet", "Kq",
                "Qutu", "Kq", "Qutu", "Litr", "Metre", "Qalınlıq", "Hündürlük", "En", "Sm", "Mm", "Km", "Qr");
        //Check if unit already exists
        if(checkBeforeCreate(mockMvc, objectMapper, authHeader, randomUnit))
            return;
        //Create unit if not exist
        UnitCreateDto unitCreateDto = new UnitCreateDto(randomUnit, UnitTypeEnum.QUANTITY);
        //perform create request
        mockMvc.perform(post("/api/unit")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(unitCreateDto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }

    public static void createDuplicateCode(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //define payload
        Faker faker = new Faker();
        String randomUnit = faker.options().option("1 pcs", "1 unit", "1 piece", "1 Edet", "Kq",
                "Qutu", "Kq", "Qutu", "Litr", "Metre", "Qalınlıq", "Hündürlük", "En", "Sm", "Mm", "Km", "Qr");
        //Create unit if not exist

        UnitCreateDto unitCreateDto = new UnitCreateDto(randomUnit, UnitTypeEnum.QUANTITY);
        //perform create request
        mockMvc.perform(post("/api/unit")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(unitCreateDto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        //perform create request
        mockMvc.perform(post("/api/unit")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(unitCreateDto)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data").isEmpty())
                .andExpect(jsonPath("$.error").exists())
                .andExpect(jsonPath("$.error.code").value("4006"))
                .andExpect(jsonPath("$.error.details").isArray())
                .andExpect(jsonPath("$.error.instance").value("/api/unit"))
                .andExpect(jsonPath("$.error.timestamp").exists());

    }


    public static boolean checkBeforeCreate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader, String unitName) throws Exception {
        //fetch list of units
        String json = mockMvc.perform(post("/api/unit/list")
                        .header("Authorization", authHeader)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();
        //parse response
        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert to list of UnitDto
        List<UnitDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<UnitDto>>() {}
        );
        //check if unit exists
        for (UnitDto unitDto : list) {
            if (unitDto.code().equalsIgnoreCase(unitName)) {
                return true;
            }
        }
        //unit does not exist
        return false;
    }


    public static UnitDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //ensure at least one unit exists
        create(mockMvc, objectMapper, authHeader);
        //fetch list of units
        String json = mockMvc.perform(post("/api/unit/list")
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
        //convert to list of UnitDto
        List<UnitDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<UnitDto>>() {}
        );
        //return first unit from the list
        return list.getFirst();
    }

}
