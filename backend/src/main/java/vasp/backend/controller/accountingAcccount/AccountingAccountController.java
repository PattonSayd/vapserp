package vasp.backend.controller.accountingAcccount;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.AccountingAccountService;
import vasp.backend.service.SearchSpecification;

import java.util.UUID;

@RestController
@RequestMapping("/api/accounting-account")
public class AccountingAccountController {

    private final AccountingAccountService accService;
    private final SearchSpecification<AccountingAccount> filtersSpecification;

    public AccountingAccountController(AccountingAccountService accService, SearchSpecification<AccountingAccount> filtersSpecification) {
        this.accService = accService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<Slice<NamedRef>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(accService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<NamedRef> getById(@PathVariable UUID id) {
        return accService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("SubGroup not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<NamedRef> create(@Valid @RequestBody SingleStringRequestDTo request) {
        return ResponseWrapper.success(accService.save(request));
    }


    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = accService.deleteArea(id);
        return deleted ? ResponseWrapper.success("Deleted", "Accounting-Account deleted")
                : ResponseWrapper.error("Accounting-Account not found");
    }
}
