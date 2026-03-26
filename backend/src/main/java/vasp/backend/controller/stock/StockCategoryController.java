package vasp.backend.controller.stock;


import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.StockCategoryDto;
import vasp.backend.entities.stock.StockCategory;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.StockCategoryService;
import vasp.backend.validator.stock.StockCategoryValidator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/stock/category")
public class StockCategoryController {

    private final StockCategoryService stockCategoryService;
    private final SearchSpecification<StockCategory> filtersSpecification;
    private final StockCategoryValidator validator;

    public StockCategoryController(StockCategoryService stockCategoryService,
                                   SearchSpecification<StockCategory> filtersSpecification,
                                   StockCategoryValidator validator) {
        this.stockCategoryService = stockCategoryService;
        this.filtersSpecification = filtersSpecification;
        this.validator = validator;
    }

    //region------------------------------- READ ----------------------------------

    @PostMapping("/list")
    public ResponseWrapper<Slice<StockCategoryDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("name", "createdAt", "updatedAt"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(stockCategoryService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CATEGORY_DEFINITION_CARD)
    public ResponseWrapper<StockCategoryDto> getById(@PathVariable UUID id) {
        return stockCategoryService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Stock Category not found: " + id));
    }
    //endregion

    //region ------------------------------- Create ----------------------------------

    @PostMapping
    public ResponseWrapper<StockCategoryDto> create(@Valid @RequestBody SingleStringRequestDTo incoming) {
        /// Validate
        validator.validate(incoming.name());
        /// Response
        return ResponseWrapper.success(stockCategoryService.save(incoming.name()));
    }
    //endregion

    //region ------------------------------- Create ----------------------------------

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody SingleStringRequestDTo incoming) {
        //update
        stockCategoryService.update(id, incoming.name());
        //response
        return ResponseWrapper.success("Category updated successfully");
    }

    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = stockCategoryService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Stock Category not found: " + id);
    }
    //endregion


}
