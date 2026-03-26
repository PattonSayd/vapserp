package vasp.backend.validator.stock;

import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.manufacturer.ManufacturerDto;

public interface ManufacturerValidator {
    void validate(SingleStringRequestDTo createDto);
}
