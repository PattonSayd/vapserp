package vasp.backend.controller.stock;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.validation.Valid;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.PatchSingleStringRequestDto;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;
import vasp.backend.entities.stock.StockMainGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.StockMainGroupService;

import java.util.UUID;

@RestController
@RequestMapping("/api/stock/main-group")

public class StockMainGroupController {

    private final StockMainGroupService stockMainGroupService;
    private final SearchSpecification<StockMainGroup> filtersSpecification;

    public StockMainGroupController(StockMainGroupService stockMainGroupService, SearchSpecification<StockMainGroup> filtersSpecification) {
        this.stockMainGroupService = stockMainGroupService;
        this.filtersSpecification = filtersSpecification;
    }

    //region -------------------------------READ ------------------------------------------------

    @PostMapping("/list")
    public ResponseWrapper<Slice<StockMainGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(stockMainGroupService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    public ResponseWrapper<StockMainGroupDto> getById(@PathVariable UUID id) {
        return stockMainGroupService.findById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Main Group not found: " + id));
    }

    //endregion

    //region -------------------------------CREATE --------------------------------------------
    @PostMapping
    public ResponseWrapper<StockMainGroupDto> create(@Valid @RequestBody SingleStringRequestDTo incomingRequest) {

        StockMainGroupDto savedDto = stockMainGroupService.save(incomingRequest.name());
        return ResponseWrapper.success(savedDto);
    }
    //endregion

    //region ------------------------------- UPDATE --------------------------------------------
    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid  @RequestBody PatchSingleStringRequestDto patch) {
        stockMainGroupService.updateMainGroup(id, patch);
        return ResponseWrapper.success("Stock main group updated successfully");
    }
    //endregion

    //region ------------------------------- DELETE --------------------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = stockMainGroupService.deleteMainGroup(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("MainGroup not found: " + id);
    }
    //endregion

}
