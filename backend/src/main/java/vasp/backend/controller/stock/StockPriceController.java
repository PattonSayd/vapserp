package vasp.backend.controller.stock;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.stockPrice.StockPriceCreateDto;
import vasp.backend.dto.stock.stockPrice.StockPriceDto;
import vasp.backend.dto.stock.stockPrice.StockPriceListDto;
import vasp.backend.entities.stock.StockPrice;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.StockPriceService;

import java.util.List;
import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/stock/stock-price")
public class StockPriceController {
    private final StockPriceService stockPriceService;
    private final SearchSpecification<StockPrice> filtersSpecification;

    public StockPriceController(StockPriceService stockPriceService, SearchSpecification<StockPrice> filtersSpecification) {
        this.stockPriceService = stockPriceService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<Slice<StockPriceListDto>> getAll(@RequestBody PaginationAndFilter request) {
        try {
            if (request == null) request = new PaginationAndFilter();
            //Filtering data
            var spec = filtersSpecification.getSearchSpecification(
                    request.getSearchRequestDto(),
                    request.getGlobalOperator()
            );
            //Paginate data
            var allowedSortProps = Set.of("price", "id"); // adjust for Stock
            var defaultSort = Sort.by(Sort.Order.asc("price").ignoreCase());
            //Pageable defining
            Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

            return ResponseWrapper.success(stockPriceService.getAll(spec, pageable));
        } catch (Exception e) {
            return ResponseWrapper.error(e.getMessage());
        }
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<StockPriceDto> getById(@PathVariable UUID id) {
        return stockPriceService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Stock price not found: " + id));
    }

    @GetMapping("/list/{stockCode}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<List<StockPriceDto>> getByStockCode(@PathVariable String stockCode) {
        return stockPriceService.findDtoByStockCode(stockCode)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Stock price not found: "));
    }


    @PostMapping
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<StockPriceDto> create(@Valid @RequestBody StockPriceCreateDto dto) {
        /// Response
        return ResponseWrapper.success(stockPriceService.save(dto));
    }


    @PatchMapping(path = "/{id}", consumes = "application/json-patch+json")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<StockPriceDto> update(@PathVariable UUID id, @RequestBody JsonPatch patch) {
        return ResponseWrapper.success(stockPriceService.update(id, patch));
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRICE_LIST_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = stockPriceService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Stock not found: " + id);
    }
}
