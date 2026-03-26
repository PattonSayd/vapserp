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
import vasp.backend.dto.price.PriceTypeCreateDto;
import vasp.backend.dto.price.PriceTypeDto;
import vasp.backend.entities.price.PriceType;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.price.PriceTypeService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/price/price-type")
public class PriceTypeController {

    private final PriceTypeService priceTypeService;
    private final SearchSpecification<PriceType> filtersSpecification;
    private final Validator<PriceTypeCreateDto> createValidator;


    public PriceTypeController(PriceTypeService priceTypeService, SearchSpecification<PriceType> filtersSpecification, Validator<PriceTypeCreateDto> createValidator) {
        this.priceTypeService = priceTypeService;
        this.filtersSpecification = filtersSpecification;
        this.createValidator = createValidator;
    }

    /** ------------------------------- Read ----------------------------------
     */
    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<Slice<PriceTypeDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(priceTypeService.getAll(spec, pageable));
    }

    /** Method to fetch Price Type by id
     * @param id UUID of the Price Type
     * @return ResponseWrapper of PriceTypeDto
     */
    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<PriceTypeDto> getById(@PathVariable UUID id) {
        return priceTypeService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Price Type not found: " + id));
    }

    /** Method to check if Price Type date is expired
     * @param id UUID of the Price Type
     * @return ResponseWrapper of Boolean
     */
    @GetMapping("/is-expired/{id}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<Boolean> checkPriceTypeDateIsExpired(@PathVariable UUID id) {
        boolean expired = priceTypeService.checkPriceTypeDateIsExpired(id);
        return ResponseWrapper.success(expired);
    }


    /** ------------------------------- Create ----------------------------------
     */
    @PostMapping
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<PriceTypeDto> create(@Valid @RequestBody PriceTypeCreateDto incoming) {

        createValidator.validate(incoming);
        PriceTypeDto savedDto = priceTypeService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }
    /** ------------------------------- Update ----------------------------------
     */
    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<PriceTypeDto> update(@PathVariable UUID id, @RequestBody JsonPatch patch) {
        PriceTypeDto updatedDto = priceTypeService.update(id, patch);
        return ResponseWrapper.success(updatedDto);
    }

    /** ------------------------------- DELETE ----------------------------------
     */
    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = priceTypeService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("MainGroup not found: " + id);
    }
}
