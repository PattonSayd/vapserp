package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.purchasing.delivery.DeliveryTypeCreateDto;
import vasp.backend.dto.purchasing.delivery.DeliveryTypeUpdateDto;
import vasp.backend.dto.purchasing.delivery.DeliveryTypeResponseDto;
import vasp.backend.service.DeliveryTypeService;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/delivery-types")
@RequiredArgsConstructor
public class DeliveryTypeController {
    private final DeliveryTypeService deliveryTypeService;

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody DeliveryTypeCreateDto dto) {
        deliveryTypeService.create(dto);
        return ResponseWrapper.success("Delivery type created successfully");
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody DeliveryTypeUpdateDto dto) {
        deliveryTypeService.update(id, dto);
        return ResponseWrapper.success("Delivery type updated successfully");
    }

    @GetMapping("/{id}")
    public ResponseWrapper<DeliveryTypeResponseDto> getById(@PathVariable UUID id) {
        return ResponseWrapper.success(deliveryTypeService.getById(id));
    }

    @GetMapping("/list")
    public ResponseWrapper<List<DeliveryTypeResponseDto>> getAll() {
        return ResponseWrapper.success(deliveryTypeService.getAll());
    }
}
