package vasp.backend.controller;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.currency.CurrencyCreateDto;
import vasp.backend.dto.currency.CurrencyDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.currency.CurrencyRateHistoryDto;
import vasp.backend.dto.currency.CurrencyUpdateDto;
import vasp.backend.entities.Currency;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.CurrencyRateHistoryService;
import vasp.backend.service.CurrencyService;
import vasp.backend.service.SearchSpecification;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/currency")
public class CurrencyController {

    private final CurrencyService currencyService;
    private final CurrencyRateHistoryService currencyRateHistoryService;

    private final SearchSpecification<Currency> filtersSpecification;

    public CurrencyController(CurrencyService currencyService, CurrencyRateHistoryService currencyRateHistoryService, SearchSpecification<Currency> filtersSpecification) {
        this.currencyService = currencyService;
        this.currencyRateHistoryService = currencyRateHistoryService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<Slice<CurrencyDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("code", "name");
        var defaultSort = Sort.by(Sort.Order.asc("code").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(currencyService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<CurrencyDto> getById(@PathVariable UUID id) {
        return currencyService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Currency not found: " + id));
    }

    @PostMapping("/import/{date}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<String> importFromExternalApi(@PathVariable String date) {
        currencyService.importCurrencies(date);
        return ResponseWrapper.success("Currencies imported.");
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<CurrencyDto> create(@Valid @RequestBody CurrencyCreateDto incoming) {
        ///!TODO: Validate

        CurrencyDto savedDto = currencyService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<String> update(
            @PathVariable UUID id,
            @Valid
            @RequestBody CurrencyUpdateDto patch) {
        //update
        currencyService.update(id, patch);

        return ResponseWrapper.success("Currency updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = currencyService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Currency not found: " + id);
    }

    @GetMapping("/{currencyCode}/history")
    public ResponseWrapper<Slice<CurrencyRateHistoryDto>> getCurrencyHistory(
            @PathVariable String currencyCode,
            @RequestBody PaginationAndFilter request
    ) {
        if (!currencyService.existsByCode(currencyCode)) {
            throw new NotFoundException("Currency not found: " + currencyCode);
        }

        Pageable pageable = request.toPageable(null, Sort.by(Sort.Order.desc("date")));
        return ResponseWrapper.success(currencyRateHistoryService.getHistory(currencyCode, pageable));
    }

    @GetMapping("/{currencyCode}/last")
    public ResponseWrapper<Slice<CurrencyRateHistoryDto>> getLastChanges(
            @PathVariable String currencyCode,
            @RequestParam(defaultValue = "10") int limit
    ) {
        if (!currencyService.existsByCode(currencyCode)) {
            throw new NotFoundException("Currency not found: " + currencyCode);
        }

        if (limit < 1) {
            throw new IllegalArgumentException("Limit must be at least 1");
        }

        return ResponseWrapper.success(currencyRateHistoryService.getLastChanges(currencyCode, limit));
    }
}
