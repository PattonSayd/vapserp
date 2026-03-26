package vasp.backend.controller.movement;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingCreateDto;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingDto;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingListDto;
import vasp.backend.dto.movement.warehouseShipping.WarehouseShippingUpdateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.WarehouseShippingService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/movement/warehouse-shipping")
public class WarehouseShippingController {
    private final SearchSpecification<StockMovement> filtersSpecification;
    private final WarehouseShippingService warehouseShippingService;
    private final Validator<WarehouseShippingCreateDto> validator;

    public WarehouseShippingController(SearchSpecification<StockMovement> filtersSpecification, WarehouseShippingService warehouseShippingService, Validator<WarehouseShippingCreateDto> validator) {
        this.filtersSpecification = filtersSpecification;
        this.warehouseShippingService = warehouseShippingService;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_SHIPPING_DOCUMENT)
    public ResponseWrapper<Slice<WarehouseShippingListDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(warehouseShippingService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_SHIPPING_DOCUMENT)
    public ResponseWrapper<WarehouseShippingDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(warehouseShippingService.findDtoById(id));
    }

    @PostMapping("/{id}/{lineNumber}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_SHIPPING_DOCUMENT)
    public ResponseWrapper<Boolean> toggleDelivered(@Valid @PathVariable UUID id, @PathVariable @Min(0) Integer lineNumber) {
        return ResponseWrapper.success(warehouseShippingService.toggleDelivered(id, lineNumber));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody WarehouseShippingUpdateDto dto) {
        //Update
        warehouseShippingService.update(id, dto);
        //Save
        return ResponseWrapper.success("Warehouse entry  updated successfully");
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_SHIPPING_DOCUMENT)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody WarehouseShippingCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(warehouseShippingService.createWarehouseShipping(dto));
    }
}
