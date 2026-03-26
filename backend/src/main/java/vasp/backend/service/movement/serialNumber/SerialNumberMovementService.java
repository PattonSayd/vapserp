package vasp.backend.service.movement.serialNumber;


import jakarta.persistence.EntityManager;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.movement.summary.SerialNumberQuantitySummaryDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberCreateDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberDto;
import vasp.backend.entities.movement.SerialNumberMovement;
import vasp.backend.entities.movement.StockMovementLine;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.stock.serialNumber.SerialNumber;
import vasp.backend.enums.movement.MovementType;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.repositories.movement.SerialNumberMovementRepository;
import vasp.backend.service.stock.serialNumbers.SerialNumberService;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class SerialNumberMovementService {

    private final SerialNumberMovementRepository serialNumberMovementRepository;
    private final EntityManager entityManager;
    private final SerialNumberService serialNumberService;

    public SerialNumberMovementService(SerialNumberMovementRepository serialNumberMovementRepository,
                                       EntityManager entityManager,
                                       SerialNumberService serialNumberService) {
        this.serialNumberMovementRepository = serialNumberMovementRepository;
        this.entityManager = entityManager;
        this.serialNumberService = serialNumberService;
    }

    public List<SerialNumberMovement> buildAndValidateWithUUID(List<UUID> serialNumbers,
                                                               StockMovementLine smLine) {

        List<SerialNumberMovement> movements = new ArrayList<>();

        boolean isInterWarehouse =
                smLine.getDocumentType() == StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER;

        for (UUID id : serialNumbers) {
            if (id == null) continue;

            SerialNumber serial = ref(SerialNumber.class, id);

            // First movement: always
            movements.add(addMovement(
                    smLine,
                    serial,
                    smLine.getFromWarehouse(),
                    isInterWarehouse ? smLine.getShippingWarehouse() : smLine.getToWarehouse()
            ));

            // Delivered: second movement
            if (isInterWarehouse && smLine.isDelivered()) {
                movements.add(addMovement(
                        smLine,
                        serial,
                        smLine.getShippingWarehouse(),
                        smLine.getToWarehouse()
                ));
            }
        }

        return movements;
    }

    public List<SerialNumberMovement> buildAndValidateWithString(List<String> serialNumbers,
                                                                 StockMovementLine smLine) {

        List<SerialNumberMovement> movements = new ArrayList<>();

        boolean isInterWarehouse =
                smLine.getDocumentType() == StockDocumentType.INTER_WAREHOUSE_SHIPMENT_VOUCHER;

        for (String sn : serialNumbers) {
            if (sn == null || sn.isBlank()) continue;

            SerialNumber serial = createSerialNumber(sn, smLine.getStock());
            serial.setStock(smLine.getStock());

            // First movement: always
            movements.add(addMovement(
                    smLine,
                    serial,
                    smLine.getFromWarehouse(),
                    isInterWarehouse ? smLine.getShippingWarehouse() : smLine.getToWarehouse()
            ));

            // Delivered: second movement
            if (isInterWarehouse && smLine.isDelivered()) {
                movements.add(addMovement(
                        smLine,
                        serial,
                        smLine.getShippingWarehouse(),
                        smLine.getToWarehouse()
                ));
            }
        }

        return movements;
    }

    private SerialNumberMovement addMovement(StockMovementLine smLine,
                                             SerialNumber serial,
                                             Warehouse from,
                                             Warehouse to) {

        SerialNumberMovement sm = new SerialNumberMovement();
        sm.setStockMovementLine(smLine);
        sm.setSerialNumber(serial);
        sm.setFromWarehouse(from);
        sm.setToWarehouse(to);
        sm.setQuantity(BigDecimal.ONE);
        sm.setStock(smLine.getStock());
        sm.setType(MovementType.IN);
        return sm;
    }


    /**
     * 🆔 Creates and persists a new {@link SerialNumber} entity based on the provided serial number string
     * and associated stock ID.
     *
     * @param serialNumber The serial number string to be saved.
     * @param stock        The unique identifier of the stock item to which this serial number belongs.
     *
     * @return The persisted {@link SerialNumber} entity.
     */
    private SerialNumber createSerialNumber(String serialNumber, Stock stock) {
        Optional<SerialNumber> exist = serialNumberService.findBySerialNumberAndStockId(serialNumber, stock.getId());
        if (exist.isPresent()) {
            return exist.get();
        }
        SerialNumber newSerialNumber = SerialNumberDto.toEntity(serialNumberService.save(new SerialNumberCreateDto(serialNumber, stock.getId())));
        newSerialNumber.setStock(stock);
        return newSerialNumber;
    }


    @Transactional(readOnly = true)
    public SerialNumberQuantitySummaryDto checkByStockIdAndSerialNumber(UUID stockId, String serialNumber) {
        return serialNumberMovementRepository.getQuantityByStockIdAndSerialNumber(stockId, serialNumber);
    }

    public List<SerialNumberQuantitySummaryDto> getStockQuantity(UUID stockId, UUID warehouseId) {
        return serialNumberMovementRepository.getQuantityByWarehouseSummary(stockId, warehouseId);
    }


    @Transactional(readOnly = true)
    public List<SerialNumberQuantitySummaryDto> getQuantityAllSerialNumbersSummaryByStock(UUID stockId) {
        // 📦 Delegate query execution to repository — grouped by serialNumber
        return serialNumberMovementRepository.getQuantitySummary(stockId);
    }

    /// 🏗️ Helper to get entity reference by ID
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    public List<SerialNumberQuantitySummaryDto> getSerialNumberQuantity(String serialNumber) {
        return serialNumberMovementRepository.getSerialNumberQuantity(serialNumber);
    }

    public BigDecimal getSerialNumberQuantityWithWarehouse(String serialNumber, UUID warehouseId) {

        return serialNumberMovementRepository.getSerialNumberQuantityWithWarehouse(serialNumber, warehouseId);
    }

    @Transactional
    public void updateSerialNumberMovementsForDeliveryStatus(StockMovementLine stockMovementLine) {
        if (stockMovementLine.getSerialNumbers() == null || stockMovementLine.getSerialNumbers().isEmpty()) {
            return;
        }
        if (stockMovementLine.isDelivered()) {
            for (SerialNumberMovement snm : stockMovementLine.getSerialNumbers()) {
                if (snm.getToWarehouse() == stockMovementLine.getShippingWarehouse()) {
                    snm.setToWarehouse(stockMovementLine.getToWarehouse());
                    serialNumberMovementRepository.save(snm);
                }
            }
        } else {
            for (SerialNumberMovement snm : stockMovementLine.getSerialNumbers()) {
                if (snm.getToWarehouse() == stockMovementLine.getToWarehouse()) {
                    snm.setToWarehouse(stockMovementLine.getShippingWarehouse());
                    serialNumberMovementRepository.save(snm);
                }
            }
        }
    }
}
