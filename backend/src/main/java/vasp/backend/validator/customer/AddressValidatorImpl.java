package vasp.backend.validator.customer;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.address.AddressCreateStandaloneDto;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.customer.AreaService;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.customer.StoreBranchService;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class AddressValidatorImpl implements Validator<AddressCreateStandaloneDto> {
    private final AreaService areaService;
    private final StoreBranchService storeBranchService;
    private final CustomerService customerService;

    public AddressValidatorImpl(AreaService areaService, StoreBranchService storeBranchService, CustomerService customerService) {
        this.areaService = areaService;
        this.storeBranchService = storeBranchService;
        this.customerService = customerService;
    }

    @Override
    public void validate(AddressCreateStandaloneDto dto) {
        if (dto.customerId() == null) {
            throw new GeneralValidationException("Customer cannot be null");
        } else {
            boolean has = customerService.existsById(dto.customerId());
            if (!has) {
                throw new NotFoundException(String.format("Customer with ID %s does not exist", dto.customerId()));
            }
        }

        if (dto.countryId() != null) {
            boolean has = areaService.existsById(dto.countryId());
            if (!has) {
                throw new NotFoundException(String.format("Country with ID %s does not exist", dto.countryId()));
            }
        }
        if (dto.cityId() != null) {
            boolean has = areaService.existsById(dto.cityId());
            if (!has) {
                throw new NotFoundException(String.format("City with ID %s does not exist", dto.cityId()));
            }
        }
        if (dto.districtId() != null) {
            boolean has = areaService.existsById(dto.districtId());
            if (!has) {
                throw new NotFoundException(String.format("District with ID %s does not exist", dto.districtId()));
            }
        }

        if (dto.storeBranchId() != null) {
            boolean has = storeBranchService.existsById(dto.storeBranchId());
            if (!has) {
                throw new NotFoundException(String.format("Store Branch with ID %s does not exist", dto.storeBranchId()));
            }
        }
    }
}
