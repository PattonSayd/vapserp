package vasp.backend.validator.serviceItem;

import vasp.backend.dto.serviceItem.ServiceItemCreateDto;

public interface ServiceItemValidator {
    void validate(ServiceItemCreateDto incoming);
}
