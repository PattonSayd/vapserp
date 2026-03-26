package vasp.backend.validator.customer;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupUpdateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.validator.Validator;

@RequiredArgsConstructor
@Slf4j
@Component
public class CustomerMainGroupUpdateValidatorImpl implements Validator<CustomerMainGroupUpdateDto> {
    @Override
    public void validate(CustomerMainGroupUpdateDto updateDto) {
        if (updateDto.name() == null) {
            log.error("Main group name cannot be null");
            throw new AlreadyExistsException("Main group name cannot be null");
        }
    }
}
