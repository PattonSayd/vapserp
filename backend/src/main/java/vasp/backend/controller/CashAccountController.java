package vasp.backend.controller;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.CashAccountDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.entities.CashAccount;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.CashAccountService;
import vasp.backend.service.SearchSpecification;

import java.util.UUID;

@RestController
@RequestMapping("/api/cash-account")
public class CashAccountController {

    private final CashAccountService cashAccountService;
    private final SearchSpecification<CashAccount> filtersSpecification;

    public CashAccountController(CashAccountService cashAccountService, SearchSpecification<CashAccount> filtersSpecification) {
        this.cashAccountService = cashAccountService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<Slice<CashAccountDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(cashAccountService.getAll(spec, pageable));
    }


    @PostMapping
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<CashAccountDto> create(@Valid @RequestBody SingleStringRequestDTo dto) {
        CashAccountDto savedDto = cashAccountService.save(dto);
        return ResponseWrapper.success(savedDto);
    }


    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = cashAccountService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Cash Account deleted")
                : ResponseWrapper.error("Cash Account not found");
    }
}
