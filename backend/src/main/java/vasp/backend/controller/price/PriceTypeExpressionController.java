package vasp.backend.controller.price;


import com.github.fge.jsonpatch.JsonPatch;
import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.price.PriceTypeExpressionCreateDto;
import vasp.backend.dto.price.PriceTypeExpressionDto;
import vasp.backend.entities.price.PriceTypeExpression;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.price.PriceTypeExpressionService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/price/price-type-expression")
public class PriceTypeExpressionController {
    private final PriceTypeExpressionService priceTypeExpressionService;
    private final SearchSpecification<PriceTypeExpression> filtersSpecification;
    private final Validator<PriceTypeExpressionCreateDto> createValidator;


    public PriceTypeExpressionController(PriceTypeExpressionService priceTypeExpressionService, SearchSpecification<PriceTypeExpression> filtersSpecification, Validator<PriceTypeExpressionCreateDto> createValidator) {
        this.priceTypeExpressionService = priceTypeExpressionService;
        this.filtersSpecification = filtersSpecification;
        this.createValidator = createValidator;
    }


    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<Slice<PriceTypeExpressionDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("value").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(priceTypeExpressionService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<PriceTypeExpressionDto> getById(@PathVariable UUID id) {
        return priceTypeExpressionService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Price Type Expression not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<PriceTypeExpressionDto> create(@Valid @RequestBody PriceTypeExpressionCreateDto incoming) {

        createValidator.validate(incoming);

        PriceTypeExpressionDto savedDto = priceTypeExpressionService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<PriceTypeExpressionDto> update(@PathVariable UUID id, @RequestBody JsonPatch patch) {
        PriceTypeExpressionDto updatedDto = priceTypeExpressionService.update(id, patch);
        return ResponseWrapper.success(updatedDto);
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = priceTypeExpressionService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Price type expression not found: " + id);
    }
}
