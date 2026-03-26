package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.interWarehouseOrder.InterWarehouseOrderCreateDto;
import vasp.backend.dto.purchasing.interWarehouseOrder.InterWarehouseOrderDto;
import vasp.backend.dto.purchasing.interWarehouseOrder.InterWarehouseOrderListDto;
import vasp.backend.dto.purchasing.interWarehouseOrder.InterWarehouseOrderUpdateDto;
import vasp.backend.entities.purchasing.InterWarehouseOrder;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.InterWarehouseOrderService;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/inter-warehouse-order")
public class InterWarehouseOrderController {

    private final InterWarehouseOrderService interWarehouseOrderService;
    private final SearchSpecification<InterWarehouseOrder> filtersSpecification;
    private final Validator<InterWarehouseOrderCreateDto> validator;

    public InterWarehouseOrderController(
            InterWarehouseOrderService interWarehouseOrderService,
            SearchSpecification<InterWarehouseOrder> filtersSpecification, Validator<InterWarehouseOrderCreateDto> validator
    ) {
        this.interWarehouseOrderService = interWarehouseOrderService;
        this.filtersSpecification = filtersSpecification;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<Slice<InterWarehouseOrderListDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.desc("date").ignoreCase())
                .and(Sort.by(Sort.Order.asc("documentNumber")));
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(interWarehouseOrderService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<InterWarehouseOrderDto> getById(@PathVariable UUID id) {
        return ResponseWrapper.success(interWarehouseOrderService.findDtoById(id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody InterWarehouseOrderCreateDto createDto) {
        validator.validate(createDto);
        
        return ResponseWrapper.success(interWarehouseOrderService.save(createDto));
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody InterWarehouseOrderUpdateDto patch) {
        interWarehouseOrderService.update(id, patch);
        return ResponseWrapper.success("InterWarehouseOrder updated successfully");
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = interWarehouseOrderService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "InterWarehouseOrder deleted")
                : ResponseWrapper.error("InterWarehouseOrder not found");
    }
}
