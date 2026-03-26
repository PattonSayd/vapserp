package vasp.backend.validator.customer;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.entities.customer.CustomerMainGroup;
import vasp.backend.validator.Validator;

@RequiredArgsConstructor
@Slf4j
@Component
public class CustomerMainGroupValidatorImpl implements Validator<CustomerMainGroup> {

    @Override
    public void validate(CustomerMainGroup dto) {
        if (dto.getName() == null) {
            log.error("Main group name cannot be null");
            throw new NullPointerException("Main group name cannot be null");
        }
    }
}
