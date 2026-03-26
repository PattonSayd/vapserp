package vasp.backend.validator.warehouse;

import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Component;
import vasp.backend.dto.warehouse.WarehouseCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.WarehouseService;

@Slf4j
@Component
public class WarehouseValidatorImpl implements WarehouseValidator {

    private final WarehouseService warehouseService;

    public WarehouseValidatorImpl(@Lazy WarehouseService warehouseService) {
        this.warehouseService = warehouseService;
    }

    @Override
    public void validate(WarehouseCreateDto incoming) {
        if(warehouseService.existByName(incoming.name())){
            log.error("Warehouse with name '{}' already exists", incoming.name());
            throw new AlreadyExistsException("Warehouse with name'" + incoming.name() + "' already exists");
        }
    }
}
