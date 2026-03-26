package vasp.backend.validator.customer;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.customer.CustomerSubGroupService;
import vasp.backend.validator.Validator;

@RequiredArgsConstructor
@Slf4j
@Component
public class CustomerSubGroupCreateValidatorImpl implements Validator<CustomerSubGroupCreateDto> {

    @Autowired
    private CustomerSubGroupService customerSubGroupService;

    @Override
    public void validate(CustomerSubGroupCreateDto customerSubGroupCreateDto) {
        if (customerSubGroupService.existsByName(customerSubGroupCreateDto.name())) {
            log.error("Sub Group with name '{}' already exists", customerSubGroupCreateDto.name());
            throw new AlreadyExistsException("Sub group with name '" + customerSubGroupCreateDto.name() + "' already exists");
        }
    }
}
