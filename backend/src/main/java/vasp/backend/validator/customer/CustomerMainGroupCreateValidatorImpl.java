package vasp.backend.validator.customer;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.customer.CustomerMainGroupService;
import vasp.backend.validator.Validator;

@RequiredArgsConstructor
@Slf4j
@Component
public class CustomerMainGroupCreateValidatorImpl implements Validator<CustomerMainGroupCreateDto> {

    @Autowired
    private CustomerMainGroupService customerMainGroupService;

    @Override
    public void validate(CustomerMainGroupCreateDto createDto) {
        if (customerMainGroupService.existsByName(createDto.name())) {
            log.error("Main Group with name '{}' already exists", createDto.name());
            throw new AlreadyExistsException("Main group with name '" + createDto.name() + "' already exists");
        }
    }
}
