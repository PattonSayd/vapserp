package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.purchaseOffer.PurchaseOfferCreateDto;
import vasp.backend.dto.purchasing.purchaseOffer.PurchaseOfferResponseDto;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.PurchaseOfferService;

import java.util.Set;

@RestController
@RequestMapping("/api/purchasing/purchase-offers")
@RequiredArgsConstructor
public class PurchaseOfferController {

    private final PurchaseOfferService purchaseOfferService;
    private final SearchSpecification<PurchaseOffer> filtersSpecification;


  @GetMapping
    public ResponseWrapper<Slice<PurchaseOfferResponseDto>> getAll(@RequestBody PaginationAndFilter request) {

            if (request == null) request = new PaginationAndFilter();
            //Filtering data
            var spec = filtersSpecification.getSearchSpecification(
                    request.getSearchRequestDto(),
                    request.getGlobalOperator()
            );
            //Paginate data
            var allowedSortProps = Set.of("createdAt", "updatedAt", "id");
            var defaultSort = Sort.by(Sort.Order.asc("createdAt").ignoreCase());
            //Pageable defining
            Pageable pageable = request.toPageable(allowedSortProps, defaultSort);


        return ResponseWrapper.success(purchaseOfferService.getAll(spec,pageable));
    }

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody PurchaseOfferCreateDto dto) {
        purchaseOfferService.create(dto);
        return ResponseWrapper.success("Purchase offer created successfully");
    }

//    @PatchMapping("/{id}")
//    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody PurchaseOrderUpdateDto dto) {
//        purchaseOfferService.update(id, dto);
//        return ResponseWrapper.success("Purchase order updated successfully");
//    }
//
//    @GetMapping("/{id}")
//    public ResponseWrapper<PurchaseOrderResponseDto> getById(@PathVariable UUID id) {
//        return ResponseWrapper.success(purchaseOfferService.getById(id));
//    }
//

}

