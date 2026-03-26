package vasp.backend.validator.serviceItem;

import vasp.backend.dto.serviceItem.ServiceItemSubGroupCreateDto;

public interface ServiceItemSubGroupValidator {
    void validate(ServiceItemSubGroupCreateDto incoming);
}
