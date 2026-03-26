package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.purchasing.givenOrder.PurchaseGivenOrderCreateDto;
import vasp.backend.service.purchasing.PurchaseGivenOrderService;

@RestController
@RequestMapping("/api/purchasing/purchase-orders")
@RequiredArgsConstructor
public class PurchaseOrderController {
    private final PurchaseGivenOrderService purchaseOrderService;

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody PurchaseGivenOrderCreateDto dto) {
        purchaseOrderService.create(dto);
        return ResponseWrapper.success("Purchase order created successfully");
    }
//
//    @PatchMapping("/{id}")
//    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody PurchaseOrderUpdateDto dto) {
//        purchaseOrderService.update(id, dto);
//        return ResponseWrapper.success("Purchase order updated successfully");
//    }
//
//    @GetMapping("/{id}")
//    public ResponseWrapper<PurchaseOrderResponseDto> getById(@PathVariable UUID id) {
//        return ResponseWrapper.success(purchaseOrderService.getById(id));
//    }
//
//    @GetMapping
//    public ResponseWrapper<List<PurchaseOrderResponseDto>> getAll() {
//        return ResponseWrapper.success(purchaseOrderService.getAll());
//    }
}

