package vasp.backend.dto.movement.warehouseCountEntry;

import vasp.backend.dto.common.NameIdCode;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovementLine;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public record WarehouseCountEntryDetailsReadDto(UUID id,
                                                Integer lineNumber,
                                                NameIdCode product,
                                                NamedRef toWarehouse,
                                                BigDecimal quantity,
                                                NamedRef stockUnit,
                                                BigDecimal unitPrice,
                                                BigDecimal subTotal,
                                                BigDecimal netAmount,
                                                BigDecimal netWeight,
                                                BigDecimal costPrice,
                                                NamedRef batch,
                                                NamedRef responsibilityCenter,
                                                NamedRef project,
                                                NamedRef expense,
                                                String description,
                                                List<NamedRef> colors,
                                                List<NamedRef> sizes,
                                                List<NamedRef> serialNumbers
                                             )
{

    public static WarehouseCountEntryDetailsReadDto fromEntity(StockMovementLine lines,
                                                               List<NamedRef> colors,
                                                               List<NamedRef> sizes,
                                                               List<NamedRef> serialNumbers) {
        return new WarehouseCountEntryDetailsReadDto(
                    lines.getId(),
                    lines.getLineNumber(),
                    lines.getStock() != null ? new NameIdCode(lines.getStock().getId(),lines.getStock().getCode(),lines.getStock().getName()) : null,
                    lines.getToWarehouse() !=  null ? new NamedRef(lines.getToWarehouse().getId(),lines.getToWarehouse().getName()) : null,
                    lines.getQuantity(),
                    lines.getUnit()!=  null ? new NamedRef(lines.getUnit().getId(),lines.getUnit().getUnit().getCode())  : null,
                    lines.getUnitPrice(),
                    lines.getSubTotal(),
                    lines.getNetAmount(),
                    lines.getNetWeight(),
                    lines.getCostPrice(),
                    lines.getBatch() != null ? new NamedRef(lines.getBatch().getId(),lines.getBatch().getCode())  : null,
                    lines.getResponsibilityCenter() != null ? new NamedRef(lines.getResponsibilityCenter().getId(),lines.getResponsibilityCenter().getName()) : null,
                    lines.getProject() != null ? new NamedRef(lines.getProject().getId(),lines.getProject().getName()) : null,
                    lines.getExpense() != null ? new NamedRef(lines.getExpense().getId(),lines.getExpense().getName()) : null,
                    lines.getLineDescription(),
                    colors,
                    sizes,
                    serialNumbers);
    }
}
