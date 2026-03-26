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
import vasp.backend.dto.movement.saleWaybill.SaleWaybillCreateDto;
import vasp.backend.dto.movement.saleWaybill.SaleWaybillDto;
import vasp.backend.dto.movement.saleWaybill.SaleWaybillListDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.SaleWaybillService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/movement/sale-waybill")
public class SaleWaybillController {
    private final SearchSpecification<StockMovement> filtersSpecification;
    private final SaleWaybillService purchaseWaybillService;
    private final Validator<SaleWaybillCreateDto> validator;

    public SaleWaybillController(SearchSpecification<StockMovement> filtersSpecification,
                                 SaleWaybillService purchaseWaybillService,
                                 Validator<SaleWaybillCreateDto> validator) {
        this.filtersSpecification = filtersSpecification;
        this.purchaseWaybillService = purchaseWaybillService;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.SALE_WAYBILL)
    public ResponseWrapper<Slice<SaleWaybillListDto>> getAll(@RequestBody PaginationAndFilter request) {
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
    @BusinessOperation(ModuleItemEnum.SALE_WAYBILL)
    public ResponseWrapper<SaleWaybillDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(purchaseWaybillService.findDtoById(id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.SALE_WAYBILL)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody SaleWaybillCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(purchaseWaybillService.createSaleWaybill(dto));
    }
}
