package vasp.backend.validator.purchasing.importAccountingGroup;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.importAccountingGroup.ImportAccountingGroupCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.AccountingAccountService;
import vasp.backend.service.purchasing.ImportAccountingGroupService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@Slf4j
@Component
public class ImportAccountingGroupCreateValidatorImpl implements Validator<ImportAccountingGroupCreateDto> {

    private final ImportAccountingGroupService importAccountingGroupService;
    private final AccountingAccountService accountingAccountService;

    public ImportAccountingGroupCreateValidatorImpl(ImportAccountingGroupService importAccountingGroupService,
                                                    AccountingAccountService accountingAccountService) {
        this.importAccountingGroupService = importAccountingGroupService;
        this.accountingAccountService = accountingAccountService;
    }

    @Override
    public void validate(ImportAccountingGroupCreateDto dto) {
        // Validate name
        if (dto.name() == null || dto.name().isBlank()) {
            throw new GeneralValidationException("Import Accounting Group name must not be empty.");
        }
        if (dto.name().length() > 100) {
            throw new GeneralValidationException("Import Accounting Group name must not exceed 100 characters.");
        }

        // Validate all expense IDs
        validateExpenseId(dto.freightExpenseId(), "Freight Expense");
        validateExpenseId(dto.insuranceExpenseId(), "Insurance Expense");
        validateExpenseId(dto.customsExpenseId(), "Customs Expense");
        validateExpenseId(dto.bankExpenseId(), "Bank Expense");
        validateExpenseId(dto.otherExpense1Id(), "Other Expense 1");
        validateExpenseId(dto.otherExpense2Id(), "Other Expense 2");
        validateExpenseId(dto.otherExpense3Id(), "Other Expense 3");
        validateExpenseId(dto.otherExpense4Id(), "Other Expense 4");
        validateExpenseId(dto.otherExpense5Id(), "Other Expense 5");

        // Check for duplicate name
        if (importAccountingGroupService.existsByName(dto.name())) {
            throw new AlreadyExistsException("Import Accounting Group with name " + dto.name() + " already exists.");
        }
    }

    private void validateExpenseId(UUID id, String fieldName) {
        if (id == null || !accountingAccountService.existsById(id)) {
            throw new NotFoundException(fieldName + " Account with id " + id + " does not exist.");
        }
    }
}
