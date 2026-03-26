package vasp.backend.validator.purchasing.fixedAssetsAccountingGroup;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.purchasing.fixedAssetsAccountingGroup.FixedAssetsAccountingGroupCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.AccountingAccountService;
import vasp.backend.service.purchasing.FixedAssetsAccountingGroupService;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class FixedAssetsAccountingGroupCreateValidatorImpl implements Validator<FixedAssetsAccountingGroupCreateDto> {

    private final FixedAssetsAccountingGroupService accountingGroupService;
    private final AccountingAccountService accountingAccountService;

    public FixedAssetsAccountingGroupCreateValidatorImpl(FixedAssetsAccountingGroupService accountingGroupService,
                                                         AccountingAccountService accountingAccountService) {
        this.accountingGroupService = accountingGroupService;
        this.accountingAccountService = accountingAccountService;
    }

    @Override
    public void validate(FixedAssetsAccountingGroupCreateDto dto) {
        // Validate name
        if (dto.name() == null || dto.name().isBlank()) {
            throw new GeneralValidationException("Accounting Group name must not be empty.");
        }
        if (dto.name().length() > 100) {
            throw new GeneralValidationException("Accounting Group name must not exceed 100 characters.");
        }

        // Validate fixedAssetAccountId
        if (dto.fixedAssetAccountId() == null || !accountingAccountService.existsById(dto.fixedAssetAccountId())) {
            throw new NotFoundException("Fixed Asset Account with id " + dto.fixedAssetAccountId() + " does not exist.");
        }

        // Validate depreciationExpenseAccountId
        if (dto.depreciationExpenseAccountId() == null || !accountingAccountService.existsById(dto.depreciationExpenseAccountId())) {
            throw new NotFoundException("Depreciation Expense Account with id " + dto.depreciationExpenseAccountId() + " does not exist.");
        }

        // Validate salesProfitAccountId
        if (dto.salesProfitAccountId() == null || !accountingAccountService.existsById(dto.salesProfitAccountId())) {
            throw new NotFoundException("Sales Profit Account with id " + dto.salesProfitAccountId() + " does not exist.");
        }

        // Check for duplicate name
        if (accountingGroupService.existsByName(dto.name())) {
            throw new AlreadyExistsException("Accounting Group with name " + dto.name() + " already exists.");
        }
    }
}
