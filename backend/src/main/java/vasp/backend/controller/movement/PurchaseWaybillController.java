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
import vasp.backend.dto.movement.purchaseWaybill.PurchaseWaybillCreateDto;
import vasp.backend.dto.movement.purchaseWaybill.PurchaseWaybillDto;
import vasp.backend.dto.movement.purchaseWaybill.PurchaseWaybillListDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.PurchaseWaybillService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;


@RestController
@RequestMapping("api/movement/purchase-waybill")
public class PurchaseWaybillController {
    private final SearchSpecification<StockMovement> filtersSpecification;
    private final PurchaseWaybillService purchaseWaybillService;
    private final Validator<PurchaseWaybillCreateDto> validator;

    public PurchaseWaybillController(SearchSpecification<StockMovement> filtersSpecification, PurchaseWaybillService purchaseWaybillService, Validator<PurchaseWaybillCreateDto> validator) {
        this.filtersSpecification = filtersSpecification;
        this.purchaseWaybillService = purchaseWaybillService;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PURCHASE_WAYBILL)
    public ResponseWrapper<Slice<PurchaseWaybillListDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(purchaseWaybillService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PURCHASE_WAYBILL)
    public ResponseWrapper<PurchaseWaybillDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(purchaseWaybillService.findDtoById(id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.PURCHASE_WAYBILL)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody PurchaseWaybillCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(purchaseWaybillService.createPurchaseWaybill(dto));
    }
}
