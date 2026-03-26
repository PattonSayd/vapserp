package vasp.backend.controller.stock;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.subGroup.StockSubGroupCreateDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupDto;
import vasp.backend.dto.stock.subGroup.StockSubGroupUpdateDto;
import vasp.backend.entities.stock.StockSubGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.StockSubGroupService;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/stock/sub-group")
@RequiredArgsConstructor
public class StockSubGroupController {

    private final StockSubGroupService stockSubGroupService;

    @Autowired
    private SearchSpecification<StockSubGroup> filtersSpecification;

    //region  ------------------------------- Read ----------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.SUB_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Slice<StockSubGroupDto>> getAll(@RequestBody(required = false) PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();

        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );

        Pageable pageable = request.toPageable(
                Set.of("name", "createdAt", "updatedAt", "id"),
                Sort.by(Sort.Order.asc("name").ignoreCase())
        );

        return ResponseWrapper.success(stockSubGroupService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    public ResponseWrapper<StockSubGroupDto> GetById(@PathVariable UUID id) {
        return stockSubGroupService.findById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Stock sub group not found: " + id));
    }

    //endregion

    /* ------------------------------- Create ---------------------------------- */

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody StockSubGroupCreateDto dto) {
        //save
        stockSubGroupService.save(dto);
        //Response
        return ResponseWrapper.success("Stock Sub Group created successfully: " );
    }

    /* ------------------------------- Update ---------------------------------- */
    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @RequestBody StockSubGroupUpdateDto patch) {
        stockSubGroupService.update(id, patch);
        return ResponseWrapper.success("Updated successfully");
    }
    //endregion

    /* ------------------------------- DELETE ---------------------------------- */

    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = stockSubGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true, "Stock Sub Group ") : ResponseWrapper.error("SubGroup not found: " + id);
    }
    //endregion
}
