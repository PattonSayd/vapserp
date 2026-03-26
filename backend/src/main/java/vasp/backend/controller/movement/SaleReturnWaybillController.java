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
import vasp.backend.dto.movement.saleReturnWaybill.SaleReturnWaybillCreateDto;
import vasp.backend.dto.movement.saleReturnWaybill.SaleReturnWaybillDto;
import vasp.backend.dto.movement.saleReturnWaybill.SaleReturnWaybillListDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.movement.SaleReturnWaybillService;
import vasp.backend.validator.Validator;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/movement/sale-return-waybill")
public class SaleReturnWaybillController {
    private final SearchSpecification<StockMovement> filtersSpecification;
    private final SaleReturnWaybillService saleReturnWaybillService;
    private final Validator<SaleReturnWaybillCreateDto> validator;

    public SaleReturnWaybillController(SearchSpecification<StockMovement> filtersSpecification, SaleReturnWaybillService saleReturnWaybillService, Validator<SaleReturnWaybillCreateDto> validator) {
        this.filtersSpecification = filtersSpecification;
        this.saleReturnWaybillService = saleReturnWaybillService;
        this.validator = validator;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.SALE_RETURN_WAYBILL)
    public ResponseWrapper<Slice<SaleReturnWaybillListDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(saleReturnWaybillService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.SALE_RETURN_WAYBILL)
    public ResponseWrapper<SaleReturnWaybillDto> getById(@Valid @PathVariable UUID id) {
        return ResponseWrapper.success(saleReturnWaybillService.findDtoById(id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.SALE_RETURN_WAYBILL)
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody SaleReturnWaybillCreateDto dto) {
        //Validation
        validator.validate(dto);
        //Save
        return ResponseWrapper.success(saleReturnWaybillService.createSaleReturnWaybill(dto));
    }
}
