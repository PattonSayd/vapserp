package vasp.backend.controller.expense;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.expense.ExpenseSubGroupCreateDto;
import vasp.backend.dto.expense.ExpenseSubGroupDto;
import vasp.backend.entities.ExpenseSubGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.expense.ExpenseSubGroupService;

import java.util.UUID;

@RestController
@RequestMapping("/api/expense/sub-group")

public class ExpenseSubGroupController {

    private final ExpenseSubGroupService expenseSubGroupService;
    private final SearchSpecification<ExpenseSubGroup> filtersSpecification;

    public ExpenseSubGroupController(ExpenseSubGroupService expenseSubGroupService, SearchSpecification<ExpenseSubGroup> filtersSpecification) {
        this.expenseSubGroupService = expenseSubGroupService;
        this.filtersSpecification = filtersSpecification;
    }

    //region -------------------------------READ ------------------------------------------------

    @PostMapping("/list")
    public ResponseWrapper<Slice<ExpenseSubGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(expenseSubGroupService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    public ResponseWrapper<ExpenseSubGroupDto> getById(@PathVariable UUID id) {
        return expenseSubGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Main Sub Group not found: " + id));
    }

    //endregion

    /* -------------------------------CREATE -------------------------------------------- */
    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody ExpenseSubGroupCreateDto incomingRequest) {
        expenseSubGroupService.save(incomingRequest);
        return ResponseWrapper.success("Expense sub group created successfully");
    }


    /* ------------------------------- DELETE -------------------------------------------- */
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = expenseSubGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Expense sub group not found: " + id);
    }
}
