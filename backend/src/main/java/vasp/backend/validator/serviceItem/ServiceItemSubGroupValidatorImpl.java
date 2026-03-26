package vasp.backend.validator.serviceItem;

import jakarta.persistence.EntityNotFoundException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.serviceItem.ServiceItemSubGroupCreateDto;
import vasp.backend.service.serviceItem.ServiceItemMainGroupService;


@Slf4j
@Component
public class ServiceItemSubGroupValidatorImpl implements ServiceItemSubGroupValidator {

    private final ServiceItemMainGroupService serviceItemMainGroupService;

    public ServiceItemSubGroupValidatorImpl(ServiceItemMainGroupService serviceItemMainGroupService) {
        this.serviceItemMainGroupService = serviceItemMainGroupService;
    }


    @Override
    public void validate(ServiceItemSubGroupCreateDto incoming) {
        if (incoming.mainGroupId() != null && !serviceItemMainGroupService.existsById(incoming.mainGroupId())) {
            log.error("Main group with id '{}' already exists", incoming.mainGroupId());
            throw new EntityNotFoundException("Main group with id '" + incoming.mainGroupId() + "' not found");
        }
    }
}
