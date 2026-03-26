package vasp.backend.validator.customer;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupDto;
import vasp.backend.validator.Validator;

@RequiredArgsConstructor
@Slf4j
@Component
public class CustomerSubGroupUpdateValidatorImpl implements Validator<CustomerSubGroupDto> {
    @Override
    public void validate(CustomerSubGroupDto dto) {
        if (dto.name() == null) {
            log.error("Sub group name cannot be null");
            throw new NullPointerException("Main group name cannot be null");
        }
        if (dto.mainGroup() == null) {
            log.error("Sub group main group cannot be null");
            throw new NullPointerException("Main group name cannot be null");
        }
    }
}
