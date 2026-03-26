package vasp.backend.validator.admin.role;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.warehouse.WarehouseCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.WarehouseService;

@Slf4j
@Component
public class RoleValidatorImpl implements RoleValidator {


    @Override
    public void validate(SingleStringRequestDTo incoming) {

    }
}
