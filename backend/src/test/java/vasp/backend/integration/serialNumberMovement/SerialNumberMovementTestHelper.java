package vasp.backend.integration.serialNumberMovement;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberDto;
import vasp.backend.integration.stock.serialNumbers.SerialNumberCardTestHelper;

import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;

public class SerialNumberMovementTestHelper {

    public static void createTestRemoveWhenSerialNumberHasMovement(String serialNumber,UUID stockId,MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //first get serial number by name
        SerialNumberDto serialNumberDto =  SerialNumberCardTestHelper.getBySerialName(serialNumber,stockId,mockMvc,objectMapper,authHeader);
        //perform delete request and expect failure
        performDeleteRequest(serialNumberDto.id(),mockMvc,  authHeader)
                .andExpect(jsonPath("$.success").value(false));

    }

    private static ResultActions performDeleteRequest(
            UUID serialNumberId,
            MockMvc mockMvc,
            String authHeader
    ) throws Exception {

        return mockMvc.perform(delete("/api/stock/serial-number/{id}", serialNumberId)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON));
    }
}
