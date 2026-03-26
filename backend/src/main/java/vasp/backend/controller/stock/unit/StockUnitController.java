package vasp.backend.controller.stock.unit;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.unit.StockUnitCreateDto;
import vasp.backend.dto.stock.unit.StockUnitDto;
import vasp.backend.dto.stock.unit.StockUnitUpdateDto;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.StockUnitService;
import vasp.backend.validator.stock.unit.StockUnitValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/stock/stock-unit")
public class StockUnitController {

    private final StockUnitService stockUnitService;
    private final SearchSpecification<StockUnit> filtersSpecification;
    private final StockUnitValidator unitValidator;

    public StockUnitController(StockUnitService stockUnitService, SearchSpecification<StockUnit> filtersSpecification, StockUnitValidator unitValidator) {
        this.stockUnitService = stockUnitService;
        this.filtersSpecification = filtersSpecification;
        this.unitValidator = unitValidator;
    }

    /* ------------------------------- Read ---------------------------------- */

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.UNIT_DEFINITION_CARD)
    public ResponseWrapper<Slice<StockUnitDto>> getAll(@Valid  @RequestBody PaginationAndFilter request) {
            if (request == null) request = new PaginationAndFilter();
            //filtering data
            var spec = filtersSpecification.getSearchSpecification(
                    request.getSearchRequestDto(),
                    request.getGlobalOperator()
            );
            //Paginate data
            var defaultSort = Sort.by(Sort.Order.asc("stock.name").ignoreCase());
            //Pageable defining
            Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(stockUnitService.getAll(spec, pageable));
    }

    /** Method to fetch Stock Unit by id
     * @param id UUID of the Stock Unit
     * @return ResponseWrapper of StockUnitDto
     */
    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<StockUnitDto> getById(@PathVariable UUID id) {
        return stockUnitService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Stock unit not found: " + id));
    }

    /* ------------------------------- Create ---------------------------------- */

    /** Method to create a new Stock Unit
     * @param dto StockUnitCreateDto containing details of the Stock Unit to be created
     * @return ResponseWrapper with success message
     */
    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody StockUnitCreateDto dto) {
        // Validate
        unitValidator.validate(dto);
        //save
        stockUnitService.save(dto);
        // Response
        return ResponseWrapper.success("Stock unit created successfully");
    }

    /* ------------------------------- Update ---------------------------------- */

    /** Method to update an existing Stock Unit
     * @param id UUID of the Stock Unit to be updated
     * @param incoming StockUnitUpdateDto containing updated details
     * @return ResponseWrapper with success message
     */
    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody StockUnitUpdateDto incoming) {
        // update
        stockUnitService.update(id, incoming);
        // response
        return ResponseWrapper.success("Stock unit updated successfully");
    }

    //------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = stockUnitService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Stock unit not found: " + id);
    }

}
