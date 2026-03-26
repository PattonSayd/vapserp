package vasp.backend.controller;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.tax.TaxCreateDto;
import vasp.backend.dto.tax.TaxDto;
import vasp.backend.dto.tax.TaxUpdateDto;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.TaxService;

import java.util.UUID;

@RestController
@RequestMapping("/api/tax")
public class TaxController {

    private final TaxService taxService;
    private final SearchSpecification<Tax> filtersSpecification;

    public TaxController(TaxService taxService, SearchSpecification<Tax> filtersSpecification) {
        this.taxService = taxService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.TAX_DEFINITION_CARD)
    public ResponseWrapper<Slice<TaxDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(taxService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.TAX_DEFINITION_CARD)
    public ResponseWrapper<TaxDto> getById(@PathVariable UUID id) {
        return taxService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Tax not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.TAX_DEFINITION_CARD)
    public ResponseWrapper<TaxDto> create(@Valid @RequestBody TaxCreateDto areaCreateDto) {
        TaxDto savedDto = taxService.save(areaCreateDto);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<String> update(
            @PathVariable UUID id,
            @Valid
            @RequestBody TaxUpdateDto patch) {
        //update
        taxService.update(id, patch);

        return ResponseWrapper.success("Tax updated successfully");
    }


    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.TAX_DEFINITION_CARD)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = taxService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Tax deleted successfully")
                : ResponseWrapper.error("Tax not found");
    }
}
