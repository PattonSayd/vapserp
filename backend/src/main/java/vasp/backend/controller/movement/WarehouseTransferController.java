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
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryUpdateDto;
import vasp.backend.dto.movement.warehouseTransfer.WarehouseTransferCreateDto;
import vasp.backend.dto.movement.warehouseTransfer.WarehouseTransferDto;
import vasp.backend.dto.movement.warehouseTransfer.WarehouseTransferListDto;
import vasp.backend.dto.movement.warehouseTransfer.WarehouseTransferUpdateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.WarehouseEntryService;
import vasp.backend.service.movement.WarehouseTransferService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/movement/warehouse-transfer")
public class WarehouseTransferController {
    private final SearchSpecification<StockMovement> filtersSpecification;
    private final WarehouseTransferService warehouseTransferService;
    private final Validator<WarehouseTransferCreateDto> validator;

    public WarehouseTransferController(SearchSpecification<StockMovement> filtersSpecification,
                                       WarehouseTransferService warehouseTransferService,
                                       Validator<WarehouseTransferCreateDto> validator) {
        this.filtersSpecification = filtersSpecification;
        this.warehouseTransferService = warehouseTransferService;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_TRANSFER_DOCUMENT)
    public ResponseWrapper<Slice<WarehouseTransferListDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(warehouseTransferService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_TRANSFER_DOCUMENT)
    public ResponseWrapper<WarehouseTransferDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(warehouseTransferService.findDtoById(id));
    }


    @PostMapping
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_TRANSFER_DOCUMENT)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody WarehouseTransferCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(warehouseTransferService.createWarehouseTransfer(dto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody WarehouseTransferUpdateDto dto) {
        //Update
        warehouseTransferService.update(id, dto);
        //Save
        return ResponseWrapper.success("Warehouse entry  updated successfully");
    }
}
