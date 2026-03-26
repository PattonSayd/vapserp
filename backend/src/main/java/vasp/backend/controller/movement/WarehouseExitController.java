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
import vasp.backend.dto.movement.warehouseExit.WarehouseExitCreateDto;
import vasp.backend.dto.movement.warehouseExit.WarehouseExitReadDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.WarehouseExitService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/movement/warehouse-exit")
public class WarehouseExitController {


    private final WarehouseExitService warehouseExitService;
    private final Validator<WarehouseExitCreateDto> validator;
    private final SearchSpecification<StockMovement> filtersSpecification;

    public WarehouseExitController(WarehouseExitService warehouseExitService, Validator<WarehouseExitCreateDto> validator, SearchSpecification<StockMovement> filtersSpecification) {
        this.warehouseExitService = warehouseExitService;
        this.validator = validator;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.TRANSFER_EXIT_WAREHOUSE_DOCUMENT)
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
    @BusinessOperation(ModuleItemEnum.TRANSFER_EXIT_WAREHOUSE_DOCUMENT)
    public ResponseWrapper<WarehouseExitReadDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(warehouseExitService.findDtoById(id));
    }


    @PostMapping
    @BusinessOperation(ModuleItemEnum.TRANSFER_EXIT_WAREHOUSE_DOCUMENT)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody WarehouseExitCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(warehouseExitService.createWarehouseReceipt(dto));
    }
}
