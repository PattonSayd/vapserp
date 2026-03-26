package vasp.backend.integration.batch;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.batch.BatchCreateDto;
import vasp.backend.dto.stock.batch.BatchReadDto;
import vasp.backend.integration.common.SearchRequestBuilderTest;

import java.math.BigDecimal;
import java.util.List;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class BatchCardTestHelper {

    private static final BigDecimal QTY_0 = BigDecimal.valueOf(0.0);


    public static void create(String partialCode,StockDto stockDto,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        BatchCreateDto batchCreateDto =  BatchCreateDto.builder()
                                                                                                .height(QTY_0)
                                                                                                .grossWeight(QTY_0)
                                                                                                .netWeight(QTY_0)
                                                                                                .width(QTY_0)
                                                                                                .length(QTY_0)
                                                                                                .gravity(QTY_0)
                                                                                                .code(partialCode).productId(stockDto.id()).build();
         //post request
        performCreateRequest(batchCreateDto, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }


    public static BatchReadDto getBatchByBatchName(String partialCode, StockDto stockDto, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        List<SearchRequestDto> filters = List.of(
                new SearchRequestDto("code", SearchRequestDto.SearchOperator.EQUAL, partialCode),
                new SearchRequestDto("stock.id", SearchRequestDto.SearchOperator.EQUAL, stockDto.id().toString())
        );

        PaginationAndFilter filter = SearchRequestBuilderTest.build(filters, PaginationAndFilter.GlobalOperator.AND);

        //post request
        String json =
                mockMvc.perform(post("/api/batch/list")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(filter)))
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data").path("content");
        //convert json to list
        List<BatchReadDto> list = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<List<BatchReadDto>>() {}
        );

        return list.getFirst();
    }

    private static ResultActions performCreateRequest(BatchCreateDto dto, MockMvc mockMvc,
                                                      ObjectMapper objectMapper, String authHeader) throws Exception {
        return mockMvc.perform(post("/api/batch")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }
}
