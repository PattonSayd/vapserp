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
import vasp.backend.dto.purchasing.returnRequest.PurchaseReturnRequestCreateDto;
import vasp.backend.dto.purchasing.returnRequest.PurchaseReturnRequestDto;
import vasp.backend.dto.purchasing.returnRequest.PurchaseReturnRequestListDto;
import vasp.backend.dto.purchasing.returnRequest.PurchaseReturnRequestUpdateDto;
import vasp.backend.entities.purchasing.PurchaseReturnRequest;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.PurchaseReturnRequestService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/return-request")
public class PurchaseReturnRequestController {

    private final PurchaseReturnRequestService purchaseReturnRequestService;
    private final SearchSpecification<PurchaseReturnRequest> filtersSpecification;
    private final Validator<PurchaseReturnRequestCreateDto> validator;

    public PurchaseReturnRequestController(
            PurchaseReturnRequestService purchaseReturnRequestService,
            SearchSpecification<PurchaseReturnRequest> filtersSpecification, Validator<PurchaseReturnRequestCreateDto> validator
    ) {
        this.purchaseReturnRequestService = purchaseReturnRequestService;
        this.filtersSpecification = filtersSpecification;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<Slice<PurchaseReturnRequestListDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.desc("date").ignoreCase())
                .and(Sort.by(Sort.Order.asc("documentNumber")));
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(purchaseReturnRequestService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<PurchaseReturnRequestDto> getById(@PathVariable UUID id) {
        return ResponseWrapper.success(purchaseReturnRequestService.findDtoById(id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody PurchaseReturnRequestCreateDto createDto) {
        validator.validate(createDto);

        purchaseReturnRequestService.save(createDto);
        return ResponseWrapper.success(purchaseReturnRequestService.save(createDto));
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody PurchaseReturnRequestUpdateDto patch) {
        purchaseReturnRequestService.update(id, patch);
        return ResponseWrapper.success("PurchaseReturnRequest updated successfully");
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.INTER_WAREHOUSE_ORDER_DOCUMENT)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = purchaseReturnRequestService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "PurchaseReturnRequest deleted")
                : ResponseWrapper.error("PurchaseReturnRequest not found");
    }
}
