package vasp.backend.controller.stock;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.*;
import vasp.backend.entities.stock.Stock;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.movement.MovementType;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.StockService;
import vasp.backend.validator.stock.StockValidator;

import java.util.List;
import java.util.Set;
import java.util.UUID;


@RestController
@RequestMapping("/api/stock")
public class StockController {

    private final StockService stockService;
    private final StockValidator stockValidator;

    private final SearchSpecification<Stock> filtersSpecification;

    public StockController(StockService stockService,
                                            StockValidator stockValidator,
                                            SearchSpecification<Stock> filtersSpecification) {
        this.stockService = stockService;
        this.stockValidator = stockValidator;
        this.filtersSpecification = filtersSpecification;
    }

    /*  ------------------------------ READ ---------------------------------- */

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<Slice<StockListDto>> getAll(@RequestBody PaginationAndFilter request) {
            if (request == null) request = new PaginationAndFilter();
            //Filtering data
            var spec = filtersSpecification.getSearchSpecification(
                    request.getSearchRequestDto(),
                    request.getGlobalOperator()
            );
            //Paginate data
            var allowedSortProps = Set.of("code", "name", "createdAt", "updatedAt", "id"); // adjust for Stock
            var defaultSort = Sort.by(Sort.Order.asc("code").ignoreCase());
            //Pageable defining
            Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

            return ResponseWrapper.success(stockService.getAll(spec, pageable));
    }

    @PostMapping("/listWithPrices")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<Slice<StockListWithPriceAndQuantityDto>> getAllWithPrices(@RequestBody PaginationAndFilter request,
                                                                                     @RequestParam(required = false) UUID customerId,
                                                                                     @RequestParam(required = false, defaultValue = "") List<UUID> warehouseList,
                                                                                     @RequestParam(required = false) MovementType movementType) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("code", "name", "createdAt", "updatedAt", "id"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("code").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(stockService.getAllWithPrices(spec, pageable,customerId,warehouseList));
    }



    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<StockDto> getById(@PathVariable UUID id) {
        return stockService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Stock not found: " + id));
    }


    /* ------------------------------- CREATE ---------------------------------- */

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody StockCreateDto dto) {
        /// Validate
        stockValidator.validate(dto);
        ///save
        stockService.saveStock(dto);
        /// Response
        return ResponseWrapper.success("Stock created successfully");
    }


    /* ------------------------------- UPDATE ---------------------------------- */


    @PatchMapping(path = "/{id}", consumes = "application/json-patch+json")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<StockDto> update(@PathVariable UUID id,@RequestBody StockUpdateDto incoming) {
        //Update
        stockService.updateStock(id, incoming);
        //Response
        return ResponseWrapper.success();
    }


    /* ------------------------------- DELETE ---------------------------------- */

    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = stockService.deleteStock(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Stock not found: " + id);
    }

}
