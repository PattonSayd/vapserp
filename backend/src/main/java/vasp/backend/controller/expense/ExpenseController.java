package vasp.backend.controller.expense;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.expense.ExpenseCreateDto;
import vasp.backend.dto.expense.ExpenseDto;
import vasp.backend.entities.Expense;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.expense.ExpenseService;

import java.util.UUID;

@RestController
@RequestMapping("/api/expense")
public class ExpenseController {

    private final ExpenseService expenseService;
    private final SearchSpecification<Expense> filtersSpecification;

    public ExpenseController(ExpenseService expenseService, SearchSpecification<Expense> filtersSpecification) {
        this.expenseService = expenseService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.EXPENSE_DEFINITION_CARD)
    public ResponseWrapper<Slice<ExpenseDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(expenseService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.EXPENSE_DEFINITION_CARD)
    public ResponseWrapper<ExpenseDto> getById(@PathVariable UUID id) {
        return expenseService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Expense not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.EXPENSE_DEFINITION_CARD)
    public ResponseWrapper<String> create(@Valid @RequestBody ExpenseCreateDto singleStringRequestDTo) {
        expenseService.save(singleStringRequestDTo);
        return ResponseWrapper.success("Expense created successfully");
    }

    @PatchMapping(path = "/{id}", consumes = "application/json-patch+json")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody ExpenseCreateDto singleStringRequestDTo) {
        expenseService.update(id,singleStringRequestDTo);
        return ResponseWrapper.success("Expense updated successfully");
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.EXPENSE_DEFINITION_CARD)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = expenseService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Expense deleted successfully")
                : ResponseWrapper.error("Expense not found");
    }
}
