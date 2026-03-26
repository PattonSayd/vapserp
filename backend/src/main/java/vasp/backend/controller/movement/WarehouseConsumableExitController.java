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
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitCreateDto;
import vasp.backend.dto.movement.warehouseConsumableExit.WarehouseConsumableExitReadDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryUpdateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.WarehouseConsumableExitService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/movement/warehouse-consumable-exit")
public class WarehouseConsumableExitController {


    private final WarehouseConsumableExitService warehouseExitService;
    private final Validator<WarehouseConsumableExitCreateDto> validator;
    private final SearchSpecification<StockMovement> filtersSpecification;

    public WarehouseConsumableExitController(WarehouseConsumableExitService warehouseExitService,
                                             Validator<WarehouseConsumableExitCreateDto> validator,
                                             SearchSpecification<StockMovement> filtersSpecification) {
        this.warehouseExitService = warehouseExitService;
        this.validator = validator;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.CONSUMABLE_EXIT_WAREHOUSE_DOCUMENT)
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

        return ResponseWrapper.success(warehouseExitService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CONSUMABLE_EXIT_WAREHOUSE_DOCUMENT)
    public ResponseWrapper<WarehouseConsumableExitReadDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(warehouseExitService.findDtoById(id));
    }



    @PostMapping
    @BusinessOperation(ModuleItemEnum.CONSUMABLE_EXIT_WAREHOUSE_DOCUMENT)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody WarehouseConsumableExitCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(warehouseExitService.create(dto));
    }
}
