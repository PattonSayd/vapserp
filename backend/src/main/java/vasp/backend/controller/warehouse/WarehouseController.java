package vasp.backend.controller.warehouse;


import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.warehouse.WarehouseCreateDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.dto.warehouse.WarehouseUpdateDto;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.WarehouseService;
import vasp.backend.validator.Validator;
import vasp.backend.validator.warehouse.WarehouseValidator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/warehouse")
public class WarehouseController {

    private final WarehouseService warehouseService;
    private final SearchSpecification<Warehouse> filtersSpecification;

    public WarehouseController(WarehouseService warehouseService,
                               SearchSpecification<Warehouse> filtersSpecification) {
        this.warehouseService = warehouseService;
        this.filtersSpecification = filtersSpecification;
    }

    /*------------------------------- READ ---------------------------------- */

    @PostMapping("/list")
    public ResponseWrapper<Slice<WarehouseDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("name", "createdAt", "updatedAt"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(warehouseService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<WarehouseDto> getById(@PathVariable UUID id) {
        return warehouseService.findById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Warehouse not found: " + id));
    }
    //endregion

    //region ------------------------------- Create ----------------------------------

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody WarehouseCreateDto dto) {
        //Save
        warehouseService.save(dto);
        //Success response
        return ResponseWrapper.success("Warehouse created successfully");
    }
    //endregion

    //region ------------------------------- Create ----------------------------------

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody WarehouseUpdateDto incoming) {

        warehouseService.update(id, incoming);

        return ResponseWrapper.success("Warehouse updated successfully");
    }
    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = warehouseService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Warehouse not found: " + id);
    }
    //endregion
}
