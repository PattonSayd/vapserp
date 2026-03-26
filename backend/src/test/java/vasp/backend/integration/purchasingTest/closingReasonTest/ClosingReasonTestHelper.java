package vasp.backend.integration.purchasingTest.closingReasonTest;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.purchasing.reason.ClosingReasonCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberCreateDto;
import vasp.backend.integration.stock.StockTestHelper;


import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class ClosingReasonTestHelper {

    public static void create(String serialNumber, MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //creat stock first
        ClosingReasonCreateDto createDto =  new ClosingReasonCreateDto("Reason A", "Description for Reason A");

        //post request
        performCreateRequest(createDto, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
    }



    public static void checkDuplicate(MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //creat stock first
        ClosingReasonCreateDto createDto =  new ClosingReasonCreateDto("Reason A", "Description for Reason A");

        //post request
        performCreateRequest(createDto, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        //post request
        performCreateRequest(createDto, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data").isEmpty())
                .andExpect(jsonPath("$.error").exists())
                .andExpect(jsonPath("$.error.code").value("4006"))
                .andExpect(jsonPath("$.error.details").isArray())
                .andExpect(jsonPath("$.error.instance").value("/api/purchasing/closing-reasons"))
                .andExpect(jsonPath("$.error.timestamp").exists());;
    }



    private static ResultActions performCreateRequest(ClosingReasonCreateDto dto, MockMvc mockMvc,
                                                      ObjectMapper objectMapper, String authHeader) throws Exception {
        return mockMvc.perform(post("/api/purchasing/closing-reasons")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }
}

