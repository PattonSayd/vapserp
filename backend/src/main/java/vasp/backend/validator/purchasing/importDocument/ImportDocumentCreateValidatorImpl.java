package vasp.backend.validator.purchasing.importDocument;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.area.AreaDto;
import vasp.backend.dto.purchasing.importDocument.ImportDocumentCreateDto;
import vasp.backend.enums.AreaType;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.customer.AreaService;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.purchasing.CustomsService;
import vasp.backend.service.purchasing.ImportDocumentService;
import vasp.backend.service.purchasing.ImportAccountingGroupService;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class ImportDocumentCreateValidatorImpl implements Validator<ImportDocumentCreateDto> {

    private final ImportDocumentService importDocumentService;
    private final CustomerService customerService;
    private final AreaService areaService;
    private final CustomsService customsService;
    private final ImportAccountingGroupService accountingGroupService;

    public ImportDocumentCreateValidatorImpl(ImportDocumentService importDocumentService,
                                             CustomerService customerService,
                                             AreaService areaService,
                                             CustomsService customsService,
                                             ImportAccountingGroupService accountingGroupService) {
        this.importDocumentService = importDocumentService;
        this.customerService = customerService;
        this.areaService = areaService;
        this.customsService = customsService;
        this.accountingGroupService = accountingGroupService;
    }

    @Override
    public void validate(ImportDocumentCreateDto dto) {
        // Validate code
        if (dto.code() == null || dto.code().isBlank()) {
            throw new GeneralValidationException("Import Document code must not be empty.");
        }
        if (!dto.code().matches("^[A-Za-z0-9_-]{1,20}$")) {
            throw new GeneralValidationException("Import Document code must be alphanumeric and up to 20 characters.");
        }

        // Validate name
        if (dto.name() == null || dto.name().isBlank()) {
            throw new GeneralValidationException("Import Document name must not be empty.");
        }
        if (dto.name().length() > 100) {
            throw new GeneralValidationException("Import Document name must not exceed 100 characters.");
        }

        // Validate customerId
        if (dto.customerId() == null || !customerService.existsById(dto.customerId())) {
            throw new NotFoundException("Customer with id " + dto.customerId() + " does not exist.");
        }

        // Validate optional departureCountryId
        if (dto.departureCountryId() != null) {
            AreaDto departureCountry = areaService.findDtoById(dto.departureCountryId())
                    .orElseThrow(() -> new NotFoundException("Departure Country with id " + dto.departureCountryId() + " does not exist."));
            if (departureCountry.areaType() != AreaType.COUNTRY) {
                throw new GeneralValidationException("Departure area must be of type COUNTRY.");
            }
        }

        // Validate optional customId
        if (dto.customId() != null && !customsService.existsById(dto.customId())) {
            throw new NotFoundException("Custom with id " + dto.customId() + " does not exist.");
        }

        // Validate optional accountingGroupId
        if (dto.accountingGroupId() != null && !accountingGroupService.existsById(dto.accountingGroupId())) {
            throw new NotFoundException("Accounting Group with id " + dto.accountingGroupId() + " does not exist.");
        }

        // Validate expenseDistributionCriteria
        if (dto.expenseDistributionCriteria() == null) {
            throw new GeneralValidationException("Expense Distribution Criteria must be specified.");
        }

        // Check for duplicate code
        if (importDocumentService.existsByCode(dto.code())) {
            throw new AlreadyExistsException("Import Document with code " + dto.code() + " already exists.");
        }
    }
}
