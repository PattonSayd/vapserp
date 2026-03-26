package vasp.backend.integration.stock.barcodes;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import vasp.backend.dto.stock.barcode.StockBarcodeCreateDto;
import vasp.backend.dto.warehouse.WarehouseCreateDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.enums.WarehouseEnum;

import java.math.BigDecimal;
import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class BarcodeTestHelper {

    public static void create(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

//        Faker faker = new Faker();
//        var barcodeName = faker.animal().name();
//        var randomNumber = faker.number().numberBetween(1, 555);
//
//        mockMvc.perform(post("/api/warehouse")
//                        .header("Authorization", authHeader)
//                        .contentType(MediaType.APPLICATION_JSON)
//                        .content(objectMapper.writeValueAsString(null)))
//                .andDo(print())
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.success").value(true));
    }

    public static WarehouseDto getRandom(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        create(mockMvc, objectMapper, authHeader);

        String json = mockMvc.perform(post("/api/warehouse/list")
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

        List<WarehouseDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<WarehouseDto>>() {}
        );

        return list.getFirst();
    }

}
