package vasp.backend.integration.stock.serialNumbers;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.hamcrest.Matchers;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberCreateDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberDto;
import vasp.backend.integration.common.SearchRequestBuilderTest;
import vasp.backend.integration.stock.StockTestHelper;

import java.util.List;
import java.util.Random;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class SerialNumberCardTestHelper {

    public static void create(String serialNumber,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //creat stock first
        StockDto stockDto =  StockTestHelper.testGetByIdMethod(mockMvc, objectMapper, authHeader);
        //dto
        var serialNumberCreateDto  =  SerialNumberCreateDto.builder()
                .serialNumber(serialNumber)
                .stockId(stockDto.id())
                        .build();
         //post request
        performCreateRequest(serialNumberCreateDto, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }



    public static void checkDublicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        // Given
        String duplicateSerial = "SN123";
        StockDto stockDto =  StockTestHelper.testGetByIdMethod(mockMvc, objectMapper, authHeader);
        //
        SerialNumberCreateDto dto = new SerialNumberCreateDto(duplicateSerial, stockDto.id());

        // First call: should succeed
        performCreateRequest(dto, mockMvc, objectMapper, authHeader)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        // Second call: should fail with conflict
        performCreateRequest(dto, mockMvc, objectMapper, authHeader)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.error.code").value("4006"));
    }

    public static void checkWithNullStock(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        Random random = new Random();
        int randomNumber = random.nextInt(400) + 1;
        //dto
        var serialNumberCreateDto  =  SerialNumberCreateDto.builder()
                .serialNumber("SN"+randomNumber)
                .stockId(null)
                .build();
        //post request
        performCreateRequest(serialNumberCreateDto, mockMvc, objectMapper, authHeader)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));

    }

    public static void checkNullOrEmptySerialNumber(String serialNumber,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //create stock
        StockDto stockDto =  StockTestHelper.testGetByIdMethod(mockMvc, objectMapper, authHeader);
        //dto
        var serialNumberCreateDto  =  SerialNumberCreateDto.builder()
                .serialNumber(serialNumber)
                .stockId(stockDto.id())
                .build();
        //post request
        performCreateRequest(serialNumberCreateDto, mockMvc, objectMapper, authHeader)
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));

    }


    public static SerialNumberDto getBySerialName(String serialNumber, UUID stockId, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        List<SearchRequestDto> filters = List.of(
                new SearchRequestDto("serial", SearchRequestDto.SearchOperator.EQUAL, serialNumber),
                new SearchRequestDto("stock.id", SearchRequestDto.SearchOperator.EQUAL, stockId.toString())
        );

        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);

        //creat stock first
        String json = mockMvc.perform(post("/api/stock/serial-number/list")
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

        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");

        //convert json to list
        List<SerialNumberDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<SerialNumberDto>>() {}
        );

        return list.getFirst();
    }


    private static ResultActions performCreateRequest(SerialNumberCreateDto dto, MockMvc mockMvc,
                                                      ObjectMapper objectMapper, String authHeader) throws Exception {
        return mockMvc.perform(post("/api/stock/serial-number")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }
}
