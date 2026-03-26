package vasp.backend.validator.serviceItem;

import jakarta.persistence.EntityNotFoundException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.serviceItem.ServiceItemCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.serviceItem.ServiceItemMainGroupService;
import vasp.backend.service.serviceItem.ServiceItemService;
import vasp.backend.service.serviceItem.ServiceItemSubGroupService;
import vasp.backend.service.stock.UnitService;


@Slf4j
@Component
public class ServiceItemValidatorImpl implements ServiceItemValidator {

    private final ServiceItemMainGroupService serviceItemMainGroupService;
    private final ServiceItemSubGroupService serviceItemSubGroupService;
    private final UnitService unitService;
    private final ServiceItemService serviceItemService;

    public ServiceItemValidatorImpl(ServiceItemMainGroupService serviceItemMainGroupService, ServiceItemSubGroupService serviceItemSubGroupService, UnitService unitService, ServiceItemService serviceItemService) {
        this.serviceItemMainGroupService = serviceItemMainGroupService;
        this.serviceItemSubGroupService = serviceItemSubGroupService;
        this.unitService = unitService;
        this.serviceItemService = serviceItemService;
    }


    @Override
    public void validate(ServiceItemCreateDto incoming) {

        if(serviceItemService.existByCode(incoming.code())){
            throw new AlreadyExistsException("Service item with code "+incoming.code()+" already exists");
        }

        if (incoming.mainGroupId() != null && !serviceItemMainGroupService.existsById(incoming.mainGroupId())) {
            throw new EntityNotFoundException("Main group with id '" + incoming.mainGroupId() + "' not found");
        }
        // Validate sub group exists
        if (incoming.subGroupId() != null && !serviceItemSubGroupService.existsById(incoming.subGroupId())) {
            throw new EntityNotFoundException("Sub group with id '" + incoming.subGroupId() + "' not found");
        }
        // Validate unit exists
        if (incoming.unitId() != null && !unitService.existsById(incoming.unitId())) {
            throw new EntityNotFoundException("Unit with id '" + incoming.unitId() + "' not found");
        }

    }
}
