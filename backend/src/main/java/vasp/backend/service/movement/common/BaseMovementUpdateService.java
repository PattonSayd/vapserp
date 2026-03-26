package vasp.backend.service.movement.common;

import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.stereotype.Component;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.BaseMovementLineUpdateFields;
import vasp.backend.dto.movement.common.BaseMovementUpdateFields;
import vasp.backend.entities.Project;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.movement.*;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.movement.color.ColorMovementService;
import vasp.backend.service.movement.size.SizeMovementService;
import vasp.backend.util.JsonNullableUtils;

import java.math.BigDecimal;
import java.util.List;
import java.util.Objects;
import java.util.UUID;
import java.util.function.Consumer;

/**
 * ⚙️ Base service class for updating shared fields in StockMovement entities.
 */
@Component
public class BaseMovementUpdateService {

    private final EntityManager entityManager;
    private final SizeMovementService sizeMovementService;
    private final ColorMovementService colorMovementService;

    public BaseMovementUpdateService(EntityManager entityManager,
                                     SizeMovementService sizeMovementService, ColorMovementService colorMovementService) {
        this.entityManager = entityManager;
        this.sizeMovementService = sizeMovementService;
        this.colorMovementService = colorMovementService;
    }

    /**
     * 🧩 Updates base movement fields if present in the incoming DTO.
     *
     * @param movement  The existing {@link StockMovement} entity to update.
     * @param updateDto The DTO containing nullable update fields.
     */

    public <T extends BaseMovementUpdateFields> void createBaseFields(
            StockMovement movement,
            T updateDto) {
        // 🧾 Update document serial if provided
        JsonNullableUtils.changeIfPresent(updateDto.documentDate(), movement::setDocDate);
        JsonNullableUtils.changeIfPresent(updateDto.externalDocumentNumber(), movement::setExternalDocumentNumber);
        JsonNullableUtils.changeIfPresent(updateDto.externalDocumentDate(), movement::setExternalDocumentDate);
        // 🔗 Update references if provided
        applyReferenceIfPresent(updateDto.movementGroup1(), MovementGroup.class, movement::setMovementGroupCode1);
        applyReferenceIfPresent(updateDto.movementGroup2(), MovementGroup.class, movement::setMovementGroupCode2);
        applyReferenceIfPresent(updateDto.movementGroup3(), MovementGroup.class, movement::setMovementGroupCode3);

    }


    public List<NamedRef> getMovementColors(StockMovementLine movementLine) {
        return movementLine.getColors().stream()
                .map(c -> c.getColor() == null ? null :
                        new NamedRef(c.getColor().getId(), c.getColor().getName()))
                .filter(Objects::nonNull)
                .toList();
    }

    public List<NamedRef> getMovementSizes(StockMovementLine movementLine) {
        return movementLine.getSizes().stream()
                .map(c -> c.getSize() == null ? null :
                        new NamedRef(c.getSize().getId(), c.getSize().getName()))
                .filter(Objects::nonNull)
                .toList();
    }

    public List<NamedRef> getSerialNumbers(StockMovementLine movementLine) {
        return movementLine.getSerialNumbers().stream()
                .map(c -> c.getSerialNumber() == null ? null :
                        new NamedRef(c.getSerialNumber().getId(), c.getSerialNumber().getSerial()))
                .filter(Objects::nonNull)
                .toList();
    }

    public BigDecimal calculateTotalAmount(StockMovement movement) {
        return movement.getLines().stream()
                .map(StockMovementLine::getNetAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal calculateTotalQty(StockMovement movement) {
        return movement.getLines().stream()
                .map(StockMovementLine::getQuantity)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    /// LINES
    public <T extends BaseMovementLineUpdateFields> void updateBaseLineFields(
            StockMovementLine movementLine,
            T updateDto) {

        JsonNullableUtils.changeIfPresent(updateDto.id(), movementLine::setId);
        JsonNullableUtils.changeIfPresent(updateDto.lineNumber(), movementLine::setLineNumber);
        JsonNullableUtils.changeIfPresent(updateDto.quantity(), movementLine::setQuantity);
        JsonNullableUtils.changeIfPresent(updateDto.unitPrice(), movementLine::setUnitPrice);
        JsonNullableUtils.changeIfPresent(updateDto.subTotal(), movementLine::setSubTotal);
        JsonNullableUtils.changeIfPresent(updateDto.netAmount(), movementLine::setNetAmount);
        JsonNullableUtils.changeIfPresent(updateDto.lineDescription(), movementLine::setLineDescription);

        applyReferenceIfPresent(updateDto.productId(), Stock.class, movementLine::setStock);
        applyReferenceIfPresent(updateDto.stockUnitId(), StockUnit.class, movementLine::setUnit);
        applyReferenceIfPresent(updateDto.responsibilityCenterId(), ResponsibilityCenter.class, movementLine::setResponsibilityCenter);
        applyReferenceIfPresent(updateDto.batchId(), Batch.class, movementLine::setBatch);
        applyReferenceIfPresent(updateDto.projectId(), Project.class, movementLine::setProject);

        // Sizes
        if (updateDto.sizes() != null && !updateDto.sizes().isEmpty()) {
            List<SizeMovement> sizeList = sizeMovementService.buildAndValidate(updateDto.sizes(), movementLine);
            movementLine.setSizes(sizeList);
        }
        // Color
        if (updateDto.colors() != null && !updateDto.colors().isEmpty()) {
            List<ColorMovement> colors = colorMovementService.buildAndValidate(updateDto.colors(), movementLine);
            movementLine.setColors(colors);
        }


    }

    public void handleLineRemove(StockMovement movement, JsonNullable<UUID> lineId) {

        if (!JsonNullableUtils.checkIfPresent(lineId)) {
            // Mark for removal (avoid ConcurrentModificationException)
            throw new ValidationException("Line ID must be provided for removal.");
        }

        movement.getLines().removeIf(u -> u.getId().equals(lineId.get()));
    }


    /**
     * 🧠 Applies an entity reference if the nullable field is present.
     */
    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    /**
     * 🏗️ Helper to get a managed JPA reference by ID (without fetching the full entity).
     */
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }
}
