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
import vasp.backend.dto.movement.productTransferSlip.ProductTransferSlipCreateDto;
import vasp.backend.dto.movement.productTransferSlip.ProductTransferSlipDto;
import vasp.backend.dto.movement.productTransferSlip.ProductTransferSlipListDto;
import vasp.backend.dto.movement.warehouseCountEntry.WarehouseCountEntryUpdateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.ProductTransferSlipService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/movement/product-transfer-slip")
public class ProductTransferSlipController {
    private final SearchSpecification<StockMovement> filtersSpecification;
    private final ProductTransferSlipService productTransferSlipService;
    private final Validator<ProductTransferSlipCreateDto> validator;

    public ProductTransferSlipController(SearchSpecification<StockMovement> filtersSpecification, ProductTransferSlipService productTransferSlipService, Validator<ProductTransferSlipCreateDto> validator) {
        this.filtersSpecification = filtersSpecification;
        this.productTransferSlipService = productTransferSlipService;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRODUCT_TRANSFER_SLIP)
    public ResponseWrapper<Slice<ProductTransferSlipListDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(productTransferSlipService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_TRANSFER_SLIP)
    public ResponseWrapper<ProductTransferSlipDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(productTransferSlipService.findDtoById(id));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody WarehouseCountEntryUpdateDto patch) {
        // 🛠️ Delegate update logic to the service layer
        productTransferSlipService.update(id, patch);
        // ✅ Return success response
        return ResponseWrapper.success("Warehouse count entry updated successfully");
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.PRODUCT_TRANSFER_SLIP)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody ProductTransferSlipCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(productTransferSlipService.createProductTransferSlip(dto));
    }
}
