package vasp.backend.dto.movement.common;

import jakarta.persistence.EntityManager;
import org.springframework.stereotype.Component;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.service.movement.color.ColorMovementService;
import vasp.backend.service.movement.size.SizeMovementService;

import java.util.List;
import java.util.UUID;


@Component
public class BaseMovementMapper {

    private final EntityManager entityManager;
    private final SizeMovementService sizeMovementService;
    private final ColorMovementService colorMovementService;

    public BaseMovementMapper(EntityManager entityManager,
                              SizeMovementService sizeMovementService, ColorMovementService colorMovementService) {
        this.entityManager = entityManager;
        this.sizeMovementService = sizeMovementService;
        this.colorMovementService = colorMovementService;
    }

    /**
     * Maps only shared fields — no transaction context
     */
    public StockMovementLine mapSharedLineFields(BaseMovementLineFields dto, StockMovement movement) {

        StockMovementLine line = new StockMovementLine();
        line.setStockMovement(movement);
        line.setLineNumber(dto.lineNumber());
        line.setLineDescription(dto.lineDescription());
        line.setQuantity(dto.quantity());
        line.setUnitPrice(dto.unitPrice());
        line.setSubTotal(dto.subTotal());
        line.setNetAmount(dto.netAmount());

        // 🧱 References
        line.setStock(ref(Stock.class, dto.productId()));
        line.setUnit(ref(StockUnit.class, dto.stockUnitId()));
        line.setProject(ref(Project.class, dto.projectId()));
        line.setResponsibilityCenter(ref(ResponsibilityCenter.class, dto.responsibilityCenterId()));

        return line;
    }

    public StockMovementLine mapSharedLineFields(BaseMovementLineFields dto, StockMovement movement, Warehouse fromWarehouse, Warehouse toWarehouse) {

        StockMovementLine line = new StockMovementLine();
        line.setStockMovement(movement);
        line.setLineNumber(dto.lineNumber());
        line.setLineDescription(dto.lineDescription());
        line.setQuantity(dto.quantity());
        line.setUnitPrice(dto.unitPrice());
        line.setSubTotal(dto.subTotal());
        line.setNetAmount(dto.netAmount());

        // 🧱 References
        line.setStock(ref(Stock.class, dto.productId()));
        line.setUnit(ref(StockUnit.class, dto.stockUnitId()));
        line.setProject(ref(Project.class, dto.projectId()));
        line.setResponsibilityCenter(ref(ResponsibilityCenter.class, dto.responsibilityCenterId()));
        // Warehouses
        line.setFromWarehouse(fromWarehouse);
        line.setToWarehouse(toWarehouse);

        // Sizes
        if (dto.sizes() != null && !dto.sizes().isEmpty()) {
            List<SizeMovement> sizes = sizeMovementService.buildAndValidate(dto.sizes(), line);
            line.setSizes(sizes);
        }
        // Color
        if (dto.colors() != null && !dto.colors().isEmpty()) {
            List<ColorMovement> colors = colorMovementService.buildAndValidate(dto.colors(), line);
            line.setColors(colors);
        }

        return line;
    }


    public StockMovement mapSharedFields(BaseMovementFields dto, Long documentNumber) {
        StockMovement doc = new StockMovement();
        doc.setDocumentSerial(dto.documentSerial());
        doc.setDocumentNumber(documentNumber);
        doc.setExternalDocumentNumber(dto.externalDocumentNumber());
        doc.setExternalDocumentDate(dto.externalDocumentDate());
        doc.setDocDate(dto.documentDate());
        doc.setMovementGroupCode1(ref(MovementGroup.class, dto.movementGroup1()));
        doc.setMovementGroupCode2(ref(MovementGroup.class, dto.movementGroup2()));
        doc.setMovementGroupCode3(ref(MovementGroup.class, dto.movementGroup3()));
        return doc;
    }


    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }


}
