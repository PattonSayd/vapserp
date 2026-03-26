package vasp.backend.integration.purchasingTest.purchaseRequestTest;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.SearchRequestDto;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestCreateDetailDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestCreateDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestResponseDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.enums.purchasing.ItemtypeEnum;
import vasp.backend.integration.stock.color.ColorTestHelper;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class PurchaseRequestTestHelper {

    public static DocumentResponseDto createWithIsConfirmedFalse(WarehouseDto warehouse,
                              String color,
                              StockDto stockDto,
                                                  Boolean isConfirmed,
        MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //filter color
        List<SearchRequestDto> filters = List.of( new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, color));
        // maybe use color.getName() instead of "GREEN"
        ColorDto colorDto =  ColorTestHelper.filterColor(filters, mockMvc, objectMapper, authHeader);
        // create partial color create dto
        List<PartialColorCreateDto> partialColorCreateDtos =  List.of(new PartialColorCreateDto(colorDto.id(), BigDecimal.ONE));
        // create purchase request detail dto
        List<PurchaseRequestCreateDetailDto> details = List.of(buildLines(warehouse,stockDto,partialColorCreateDtos, isConfirmed));
        //
        PurchaseRequestCreateDto requestCreateDto =  PurchaseRequestCreateDto.builder()
                .documentSerial("TST1")
                .date(LocalDate.now())
                .details(details).build();

        //post request
       String response =  performCreateRequest(requestCreateDto, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andReturn()
                .getResponse()
                .getContentAsString();

        JsonNode root = objectMapper.readTree(response);
        JsonNode content = root.path("data");
        //post request
        //convert json to list
      return objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<DocumentResponseDto>() {}
        );

    }

    public static void checkDocumentLines(DocumentResponseDto documentResponseDto,
                                          MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {

        ResultActions  request = performGetByIdRequest(documentResponseDto.id(), mockMvc, objectMapper, authHeader);
        // Parse the response to StockDto
        String json = request
                                .andDo(print())
                                .andExpect(status().isOk())
                                .andExpect(jsonPath("$.success").value(true))
                                .andReturn()
                                .getResponse()
                                .getContentAsString();

        JsonNode root = objectMapper.readTree(json);
        JsonNode content = root.path("data");
        //post request
        //convert json to list
        PurchaseRequestResponseDto data = objectMapper.readValue(
                objectMapper.treeAsTokens(content),
                new TypeReference<PurchaseRequestResponseDto>() {}
        );
    }

    public static void createWithIsConfirmedTueButApproverUserNull(WarehouseDto warehouse,
                                                  String color,
                                                  StockDto stockDto,
                                                  Boolean isConfirmed,
                                                  MockMvc mockMvc, ObjectMapper objectMapper, String authHeader) throws Exception {
        //filter color
        List<SearchRequestDto> filters = List.of( new SearchRequestDto("name", SearchRequestDto.SearchOperator.EQUAL, color));
        // maybe use color.getName() instead of "GREEN"
        ColorDto colorDto =  ColorTestHelper.filterColor(filters, mockMvc, objectMapper, authHeader);
        // create partial color create dto
        List<PartialColorCreateDto> partialColorCreateDtos =  List.of(new PartialColorCreateDto(colorDto.id(), BigDecimal.ONE));
        // create purchase request detail dto
        List<PurchaseRequestCreateDetailDto> details = List.of(buildLines(warehouse,stockDto,partialColorCreateDtos,isConfirmed));
        //
        PurchaseRequestCreateDto requestCreateDto =  PurchaseRequestCreateDto.builder()
                .documentSerial("TST1")
                .date(LocalDate.now())
                .details(details).build();

        //post request
        performCreateRequest(requestCreateDto, mockMvc, objectMapper, authHeader)
                .andDo(print())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(false));
    }


    private static PurchaseRequestCreateDetailDto buildLines(  WarehouseDto warehouseDto,StockDto stockDto,
                                                                                                List<PartialColorCreateDto> colorCreateDtos,
                                                                                                 Boolean isConfirmed
                                                                                            ) throws Exception {





       UUID unitId =  stockDto.units().getFirst().unitId();

      return   PurchaseRequestCreateDetailDto.builder()
              .lineNumber(1)
              .deliveryDate(LocalDate.now())
              .warehouseId(warehouseDto.id())
              .colors(colorCreateDtos)
              .quantity(BigDecimal.ONE)
              .deliveredQuantity(BigDecimal.ZERO)
              .itemType(ItemtypeEnum.STOCK)
              .unitId(unitId)
              .isConfirmed(isConfirmed)
              .itemId(stockDto.id()).build();
    }



    private static ResultActions performCreateRequest(PurchaseRequestCreateDto dto, MockMvc mockMvc,
                                                      ObjectMapper objectMapper, String authHeader) throws Exception {
        return mockMvc.perform(post("/api/purchasing/purchase-request")
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)));
    }

    private static ResultActions performGetByIdRequest(UUID id, MockMvc mockMvc,
                                                      ObjectMapper objectMapper, String authHeader) throws Exception {
        return mockMvc.perform(get("/api/purchasing/purchase-request/{id}", id)
                .header("Authorization", authHeader)
                .contentType(MediaType.APPLICATION_JSON));
    }
}

