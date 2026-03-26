package vasp.backend.controller.customer;

import org.springframework.web.bind.annotation.*;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.service.customer.AdditionalDetailKeyService;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/customer/additional-detail-keys")
public class AdditionalDetailKeyController {
    private final AdditionalDetailKeyService additionalDetailKeyService;

    public AdditionalDetailKeyController(AdditionalDetailKeyService additionalDetailKeyService) {
        this.additionalDetailKeyService = additionalDetailKeyService;
    }

    @GetMapping
    public List<NamedRef> getAllDistinctKeys() {
        return additionalDetailKeyService.getAllDistinctKeys();
    }

    @PostMapping
    public NamedRef create(@RequestBody String keyName) {
        return additionalDetailKeyService.create(keyName);
    }

    @PutMapping("/{id}")
    public NamedRef update(@PathVariable UUID id, @RequestBody String keyName) {
        return additionalDetailKeyService.update(id, keyName);
    }

    @DeleteMapping("/{id}")
    public boolean deleteById(@PathVariable UUID id) {
        return additionalDetailKeyService.deleteById(id);
    }
}
