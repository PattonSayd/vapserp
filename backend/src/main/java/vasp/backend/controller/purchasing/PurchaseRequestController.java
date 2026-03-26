package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.DocumentResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.request.PurchaseRequestCreateDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestResponseListDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestUpdateDto;
import vasp.backend.dto.purchasing.request.PurchaseRequestResponseDto;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.purchasing.PurchaseRequestService;
import vasp.backend.service.SearchSpecification;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/purchase-request")
public class PurchaseRequestController {


    private final PurchaseRequestService purchaseRequestService;
    private final SearchSpecification<PurchaseRequest> filtersSpecification;

    public PurchaseRequestController(PurchaseRequestService purchaseRequestService, SearchSpecification<PurchaseRequest> filtersSpecification) {
        this.purchaseRequestService = purchaseRequestService;
        this.filtersSpecification = filtersSpecification;
    }

    /*------------------- GET ---------------------*/

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PURCHASE_REQUEST)
    public ResponseWrapper<Page<PurchaseRequestResponseListDto>>  getAll(@RequestBody PaginationAndFilter request) {

        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.desc("date").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(purchaseRequestService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<PurchaseRequestResponseDto> getById(@PathVariable UUID id) {
        return ResponseWrapper.success(purchaseRequestService.getById(id));
    }



    /*------------------- Create ---------------------*/

    @PostMapping
    public ResponseWrapper<DocumentResponseDto> create(@Valid @RequestBody PurchaseRequestCreateDto dto) {
        return ResponseWrapper.success(purchaseRequestService.create(dto));
    }

    /*------------------- Update ---------------------*/

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody PurchaseRequestUpdateDto dto) {
        purchaseRequestService.update(id, dto);
        return ResponseWrapper.success("Purchase request updated successfully");
    }



}

