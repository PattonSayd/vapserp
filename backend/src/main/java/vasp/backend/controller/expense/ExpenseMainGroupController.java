package vasp.backend.controller.expense;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.expense.ExpenseMainGroupDto;
import vasp.backend.entities.ExpenseMainGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.expense.ExpenseMainGroupService;

import java.util.UUID;

@RestController
@RequestMapping("/api/expense/main-group")

public class ExpenseMainGroupController {

    private final ExpenseMainGroupService expenseMainGroupService;
    private final SearchSpecification<ExpenseMainGroup> filtersSpecification;

    public ExpenseMainGroupController(ExpenseMainGroupService expenseMainGroupService, SearchSpecification<ExpenseMainGroup> filtersSpecification) {
        this.expenseMainGroupService = expenseMainGroupService;
        this.filtersSpecification = filtersSpecification;
    }

    /* -------------------------------READ ------------------------------------------------ */

    @PostMapping("/list")
    public ResponseWrapper<Slice<ExpenseMainGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(expenseMainGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<ExpenseMainGroupDto> getById(@PathVariable UUID id) {
        return expenseMainGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Main Group not found: " + id));
    }

    /* -------------------------------CREATE -------------------------------------------- */

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody SingleStringRequestDTo incomingRequest) {

        expenseMainGroupService.save(incomingRequest);
        return ResponseWrapper.success("Expense main group created successfully");
    }

    @PatchMapping(path = "/{id}", consumes = "application/json-patch+json")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody SingleStringRequestDTo incomingRequest) {
        //save
        expenseMainGroupService.update(id,incomingRequest);
        //response
        return ResponseWrapper.success("Expense main group created successfully");
    }

    /* ------------------------------- DELETE -------------------------------------------- */
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = expenseMainGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Expense main group not found: " + id);
    }

}
