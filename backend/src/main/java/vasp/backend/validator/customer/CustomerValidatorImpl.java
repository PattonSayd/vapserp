package vasp.backend.validator.customer;

import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.customer.CustomerCreateDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.service.customer.AreaService;
import vasp.backend.service.CurrencyService;
import vasp.backend.service.customer.CustomerMainGroupService;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.customer.CustomerSubGroupService;
import vasp.backend.service.employee.EmployeeService;
import vasp.backend.service.price.PriceTypeService;
import vasp.backend.validator.Validator;


@Slf4j
@Component
public class CustomerValidatorImpl implements Validator<CustomerCreateDto> {

    private final CustomerService customerService;
    private final EmployeeService employeeService;
    private final CurrencyService currencyService;
    private final CustomerMainGroupService customerMainGroupService;
    private final CustomerSubGroupService customerSubGroupService;
    private final AreaService areaService;
    private final PriceTypeService priceTypeService;

    public CustomerValidatorImpl(@Lazy CustomerService customerService,
                                 EmployeeService employeeService,
                                 CurrencyService currencyService,
                                 CustomerMainGroupService customerMainGroupService,
                                 CustomerSubGroupService customerSubGroupService,
                                 AreaService areaService,
                                 PriceTypeService priceTypeService) {
        this.customerService = customerService;
        this.employeeService = employeeService;
        this.currencyService = currencyService;
        this.customerMainGroupService = customerMainGroupService;
        this.customerSubGroupService = customerSubGroupService;
        this.areaService = areaService;
        this.priceTypeService = priceTypeService;
    }

    @Override
    public void validate(CustomerCreateDto customerCreateDto) {
        // 1️⃣ Customer code check
        if (customerService.existsByCode(customerCreateDto.code())) {
            log.error("Customer with code '{}' already exists", customerCreateDto.code());
            throw new AlreadyExistsException("Customer with code '" + customerCreateDto.code() + "' already exists");
        }

        // 2️⃣ Chain of stores vs branches check
        boolean isChain = Boolean.TRUE.equals(customerCreateDto.chainOfStores());
        if (isChain && (customerCreateDto.branches() == null || customerCreateDto.branches().isEmpty())) {
            log.error("Customer is marked as chain of stores but no branches provided");
            throw new GeneralValidationException("Customer is marked as chain of stores but no branches provided");
        }
        if (!isChain && customerCreateDto.branches() != null && !customerCreateDto.branches().isEmpty()) {
            log.error("Customer is not marked as chain of stores but branches are provided");
            throw new GeneralValidationException("Customer is not marked as chain of stores but branches are provided");
        }

        // 3️⃣ Duplicate branch code check
        if (customerCreateDto.branches() != null) {
            long distinctCount = customerCreateDto.branches().stream()
                    .map(branch -> branch.code() != null ? branch.code().toLowerCase() : "")
                    .distinct()
                    .count();
            if (distinctCount != customerCreateDto.branches().size()) {
                log.error("Duplicate branch codes found in the provided branches");
                throw new GeneralValidationException("Duplicate branch codes found in the provided branches");
            }
        }

        // 4️⃣ Customer representative check
        if (customerCreateDto.representativeId() != null && !employeeService.existsById(customerCreateDto.representativeId())) {
            log.error("Representative with id '{}' does not exist", customerCreateDto.representativeId());
            throw new GeneralValidationException("Representative with id '" + customerCreateDto.representativeId() + "' does not exist");
        }

        // 5️⃣ Branch representative check
        if (customerCreateDto.branches() != null) {
            customerCreateDto.branches().forEach(branch -> {
                if (branch.representativeId() != null && !employeeService.existsById(branch.representativeId())) {
                    log.error("Branch representative with id '{}' does not exist", branch.representativeId());
                    throw new GeneralValidationException("Branch representative with id '" + branch.representativeId() + "' does not exist");
                }
            });
        }

        // 6️⃣ Related entity check
        checkEntityExistence("Currency", customerCreateDto.currencyId(), currencyService::existsCurrencyById);
        checkEntityExistence("Main group", customerCreateDto.mainGroupId(), customerMainGroupService::existsById);
        checkEntityExistence("Sub group", customerCreateDto.subGroupId(), customerSubGroupService::existsById);
        checkEntityExistence("Region", customerCreateDto.regionId(), areaService::existsById);
        checkEntityExistence("Price type", customerCreateDto.priceTypeId(), priceTypeService::existsById);

        // 7️⃣ SubGroup ve MainGroup relation check
        if (customerCreateDto.subGroupId() != null && customerCreateDto.mainGroupId() != null) {
            CustomerMainGroupDto mainGroup = customerSubGroupService.findMainGroupBySubGroupId(customerCreateDto.subGroupId());
            if (!customerCreateDto.mainGroupId().equals(mainGroup.id())) {
                log.error("Sub group with id '{}' does not belong to main group with id '{}'",
                        customerCreateDto.subGroupId(), customerCreateDto.mainGroupId());
                throw new GeneralValidationException(
                        "Sub group with id '" + customerCreateDto.subGroupId() + "' does not belong to main group with id '"
                                + customerCreateDto.mainGroupId() + "'"
                );
            }
        }
    }

    // Helper method
    private <T> void checkEntityExistence(String entityName, T id, java.util.function.Predicate<T> existsFunction) {
        if (id != null && !existsFunction.test(id)) {
            log.error("{} with id '{}' does not exist", entityName, id);
            throw new GeneralValidationException(entityName + " with id '" + id + "' does not exist");
        }
    }
}
