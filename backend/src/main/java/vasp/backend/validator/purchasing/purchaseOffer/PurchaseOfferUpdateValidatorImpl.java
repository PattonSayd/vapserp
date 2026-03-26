package vasp.backend.validator.purchasing.purchaseOffer;

import lombok.extern.slf4j.Slf4j;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.stereotype.Component;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.purchasing.request.PurchaseRequestCreateDetailDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestDetailsUpdateDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestUpdateDto;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.stock.StockUnitService;
import vasp.backend.util.JsonNullableUtils;

import java.util.List;
import java.util.UUID;

@Slf4j
@Component
public class PurchaseOfferUpdateValidatorImpl {

    private final PurchaseOfferCreateValidatorImpl purchaseRequestCreateValidatorImpl;

    public PurchaseOfferUpdateValidatorImpl(
            PurchaseOfferCreateValidatorImpl purchaseRequestCreateValidatorImpl,
            StockUnitService stockUnitService) {
        this.purchaseRequestCreateValidatorImpl = purchaseRequestCreateValidatorImpl;
    }

    public void validate(PurchaseRequestUpdateDto dto) {
        //Line Validation
        validateLines(dto.details());
    }


    public void validateLines(List<JsonPatchRequest<PurchaseRequestDetailsUpdateDto> > lines) {
        // Validate each line
//        for (JsonPatchRequest<PurchaseRequestDetailsUpdateDto>   line : lines) {
//
//            PurchaseRequestDetailsUpdateDto lineDto = line.getValue();
//            // Check if item is valid based on item type
//                if(line.getOperation() == JsonPatchRequest.Operation.ADD) {
//
//                       PurchaseRequestCreateDetailDto createDtoLines =  PurchaseRequestDetailsUpdateDto.toCreateDto(lineDto);
//
//                       purchaseRequestCreateValidatorImpl.validateLines(createDtoLines);
//                }else if(line.getOperation() == JsonPatchRequest.Operation.REMOVE) {
//
//                    if (!JsonNullableUtils.checkIfPresent(line.getValue().id())) {
//                        // Mark for removal (avoid ConcurrentModificationException)
//                        throw new ValidationException("Line ID must be provided for removal.");
//                    }
//                }else if(line.getOperation() == JsonPatchRequest.Operation.REPLACE) {
//
//                    if(lineDto.isClosed().isPresent() && lineDto.isClosed().get()){
//                        validateClosingReason(lineDto.closingReasonId());
//                    }
//             }
//        }
    }

    private void validateClosingReason(JsonNullable<UUID> closingReasonId) {
         if(!closingReasonId.isPresent()) {
             throw new NotFoundException("Closing reason must be provided when is closed True: ");
         }
    }
}
