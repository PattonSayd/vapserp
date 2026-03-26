package vasp.backend.dto.movement.warehouseExit;

import vasp.backend.dto.common.NameIdCode;
import lombok.Builder;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovementLine;

import java.math.BigDecimal;
import java.util.List;

@Builder
public record WarehouseExitDetailsReadDto(Integer lineNumber,
                                          NameIdCode product,
                                          NamedRef toWarehouse,
                                          BigDecimal quantity,
                                          NamedRef stockUnit,
                                          BigDecimal unitPrice,
                                          BigDecimal subTotal,
                                          BigDecimal netAmount,
                                          BigDecimal costPrice,
                                          NamedRef batch,
                                          NamedRef responsibilityCenter,
                                          NamedRef project,
                                          String description,
                                          List<NamedRef> colors,
                                          List<NamedRef> sizes,
                                          List<NamedRef> serials
) {

    public static WarehouseExitDetailsReadDto fromEntity(StockMovementLine lines, List<NamedRef> colors, List<NamedRef> sizes, List<NamedRef> serials) {
        return new WarehouseExitDetailsReadDto(
                lines.getLineNumber(),
                lines.getStock() != null ? new NameIdCode(lines.getStock().getId(),lines.getStock().getCode(), lines.getStock().getName()) : null,
                lines.getToWarehouse() != null ? new NamedRef(lines.getToWarehouse().getId(), lines.getToWarehouse().getName()) : null,
                lines.getQuantity(),
                lines.getUnit() != null ? new NamedRef(lines.getUnit().getId(), lines.getUnit().getUnit().getCode()) : null,
                lines.getUnitPrice(),
                lines.getSubTotal(),
                lines.getNetAmount(),
                lines.getCostPrice(),
                lines.getBatch() != null ? new NamedRef(lines.getBatch().getId(), lines.getBatch().getCode()) : null,
                lines.getResponsibilityCenter() != null ? new NamedRef(lines.getResponsibilityCenter().getId(), lines.getResponsibilityCenter().getName()) : null,
                lines.getProject() != null ? new NamedRef(lines.getProject().getId(), lines.getProject().getName()) : null,
                lines.getLineDescription(), colors, sizes, serials
        );
    }
}
