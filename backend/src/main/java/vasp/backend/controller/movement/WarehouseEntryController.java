package vasp.backend.controller.movement;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.movement.common.StockMovementListDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryCreateDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryReadDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryUpdateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.WarehouseEntryService;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/movement/warehouse-entry")
public class WarehouseEntryController {


    private final WarehouseEntryService warehouseEntryService;
    private final SearchSpecification<StockMovement> filtersSpecification;

    public WarehouseEntryController(WarehouseEntryService warehouseEntryService,
                                                                SearchSpecification<StockMovement> filtersSpecification) {
        this.warehouseEntryService = warehouseEntryService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<StockMovementListDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("docDate", "documentSerial", "documentNumber", "updatedAt", "id"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("docDate").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(warehouseEntryService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<WarehouseEntryReadDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(warehouseEntryService.findById(id));
    }

    @PostMapping
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody WarehouseEntryCreateDto dto) {
        //Save
        return ResponseWrapper.success(warehouseEntryService.create(dto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody WarehouseEntryUpdateDto dto) {
        //Update
        warehouseEntryService.update(id, dto);
        //Save
        return ResponseWrapper.success("Warehouse entry  updated successfully");
    }
}
