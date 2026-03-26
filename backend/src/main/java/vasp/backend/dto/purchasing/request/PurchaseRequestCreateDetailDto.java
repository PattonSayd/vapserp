package vasp.backend.dto.purchasing.request;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.purchasing.PurchaseColor;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequestLine;
import vasp.backend.entities.purchasing.PurchaseSize;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record PurchaseRequestCreateDetailDto(
    @Min(1)
    Integer lineNumber,
    @JsonFormat(pattern = "yyyy-MM-dd")
    @NotNull
    LocalDate deliveryDate,
    @NotNull
    @Schema(description = "Type of the item", example = "0" ,type = "integer", allowableValues = {"STOCK (0)","SERVICE (1)", "EXPENSE (2)", "FIXED_ASSET (3)"})
    ItemtypeEnum itemType,
    @NotEmptyOrNull
    @Schema(description = "UUID of the item")
    UUID itemId,
    @NotEmptyOrNull
    UUID unitId,
    @NotZeroPositiveNumber
    BigDecimal quantity,
    @OnlyPositiveNumber
    BigDecimal deliveredQuantity,
    @NotEmptyOrNull
    UUID warehouseId,
    UUID responsibilityCenterId,
    UUID projectId,
    String description,
    UUID batchId,
    UUID requestedBy,
    Boolean isConfirmed,
    UUID approverUserId,
    Boolean isClosed,
    UUID closingReasonId,
    List<PartialSizeCreateDto> sizes,
    List<PartialColorCreateDto> colors
) {
    public static PurchaseRequestLine fromDto(PurchaseRequest purchaseRequest, PurchaseRequestCreateDetailDto dto) {
        PurchaseRequestLine entity = new PurchaseRequestLine();
        entity.setPurchaseRequest(purchaseRequest);
        entity.setDeliveryDate(dto.deliveryDate());
        entity.setLineNumber(dto.lineNumber());
        entity.setItemType(dto.itemType());
        entity.setItem(dto.itemId());
        entity.setQuantity(dto.quantity());
        entity.setDeliveredQuantity(dto.deliveredQuantity());
        entity.setDescription(dto.description());
        entity.setIsConfirmed(dto.isConfirmed());
        entity.setIsClosed(dto.isClosed());
        return entity;
    }
}
