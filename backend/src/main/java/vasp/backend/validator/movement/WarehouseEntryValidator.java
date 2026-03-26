package vasp.backend.validator.movement;

import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryCreateDto;

public interface WarehouseEntryValidator {
    void validate(WarehouseEntryCreateDto incoming);
}
