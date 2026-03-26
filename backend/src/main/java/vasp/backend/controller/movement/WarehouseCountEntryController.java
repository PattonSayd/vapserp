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
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupUpdateDto;
import vasp.backend.dto.movement.common.StockMovementListDto;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryCreateDto;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryReadDto;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryUpdateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.WarehouseCountEntryService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/movement/warehouse-count-entry")
public class WarehouseCountEntryController {

    private final WarehouseCountEntryService warehouseReceiptService;
    private final Validator<WarehouseCountEntryCreateDto> validator;
    private final SearchSpecification<StockMovement> filtersSpecification;

    public WarehouseCountEntryController(WarehouseCountEntryService warehouseReceiptService,
                                         Validator<WarehouseCountEntryCreateDto> validator,
                                         SearchSpecification<StockMovement> filtersSpecification) {
        this.warehouseReceiptService = warehouseReceiptService;
        this.validator = validator;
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

        return ResponseWrapper.success(warehouseReceiptService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<WarehouseCountEntryReadDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(warehouseReceiptService.findDtoById(id));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody WarehouseCountEntryUpdateDto patch) {
        // 🛠️ Delegate update logic to the service layer
        warehouseReceiptService.update(id, patch);
        // ✅ Return success response
        return ResponseWrapper.success("Warehouse count entry updated successfully");
    }

    @PostMapping
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody WarehouseCountEntryCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(warehouseReceiptService.create(dto));
    }
}
