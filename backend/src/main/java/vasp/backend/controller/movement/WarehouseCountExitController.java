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
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryUpdateDto;
import vasp.backend.dto.movement.warehouseCountExit.WarehouseCountExitCreateDto;
import vasp.backend.dto.movement.warehouseCountExit.WarehouseCountExitDetailsUpdateDto;
import vasp.backend.dto.movement.warehouseCountExit.WarehouseCountExitReadDto;
import vasp.backend.dto.movement.warehouseCountExit.WarehouseCountExitUpdateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.WarehouseCountExitService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/movement/warehouse-count-exit")
public class WarehouseCountExitController {


    private final WarehouseCountExitService warehouseExitService;
    private final Validator<WarehouseCountExitCreateDto> validator;
    private final SearchSpecification<StockMovement> filtersSpecification;

    public WarehouseCountExitController(WarehouseCountExitService warehouseExitService,
                                        Validator<WarehouseCountExitCreateDto> validator,
                                        SearchSpecification<StockMovement> filtersSpecification) {
        this.warehouseExitService = warehouseExitService;
        this.validator = validator;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.COUNT_EXIT_WAREHOUSE_DOCUMENT)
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
    @BusinessOperation(ModuleItemEnum.COUNT_EXIT_WAREHOUSE_DOCUMENT)
    public ResponseWrapper<WarehouseCountExitReadDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(warehouseExitService.findDtoById(id));
    }


    @PostMapping
    @BusinessOperation(ModuleItemEnum.COUNT_EXIT_WAREHOUSE_DOCUMENT)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody WarehouseCountExitCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(warehouseExitService.create(dto));
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_SUB_GROUP_DEFINITION_CARD)
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody WarehouseCountExitUpdateDto patch) {

        warehouseExitService.update(id, patch);

        return ResponseWrapper.success("Warehouse count entry updated successfully");
    }
}
