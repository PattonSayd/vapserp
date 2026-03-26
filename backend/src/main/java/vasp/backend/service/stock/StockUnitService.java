package vasp.backend.service.stock;

import jakarta.persistence.EntityManager;
import lombok.extern.slf4j.Slf4j;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.unit.StockUnitCreateDto;
import vasp.backend.dto.stock.unit.StockUnitDto;
import vasp.backend.dto.stock.unit.StockUnitUpdateDto;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.unit.StockUnitRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

@Service
@Slf4j
public class StockUnitService extends BaseService<StockUnit, StockUnitRepository> {

    private static final String businessOperation = ModuleItemEnum.UNIT_DEFINITION_CARD.name();
    private final StockUnitRepository stockUnitRepository;
    private final EntityManager entityManager;

    public StockUnitService(StockUnitRepository stockUnitRepository,
                            PrivilegeService privilegeService,
                            UserService userService, EntityManager entityManager) {
        super(stockUnitRepository, privilegeService, userService);
        this.stockUnitRepository = stockUnitRepository;
        this.entityManager = entityManager;
    }

    /*  ------------------------------- Read ---------------------------------- */
    @Transactional(readOnly = true)
    public Page<StockUnitDto> getAll(Specification<StockUnit> searchSpecification, Pageable pageable) {
        log.info("Stock Units  retrieval requested");
        return findAllSecuredPage(searchSpecification, pageable).map(StockUnitDto::fromEntity);
    }


    @Transactional(readOnly = true)
    public Optional<StockUnitDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(StockUnitDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Boolean existByUnitId(UUID id) {
        return repository.existsByUnit_Id(((id)));
    }

    // ------------------------------- Actions --------------------------------


    @Transactional
    public boolean delete(UUID id) {
        log.info("Stock Unit: delete id: {}", id);
        return deleteWithPrivilege(businessOperation, id);
    }


    @Transactional
    public void save(StockUnitCreateDto dto) {

        // Validate that if mainUnit is true, coefficient must be 1.0
        if(dto.mainUnit() && !dto.coefficient().equals(BigDecimal.valueOf(1.0))){
            throw new IllegalArgumentException("Main unit must have coefficient of 1.0");
        }
        // Check for existing StockUnit with the same unitId and stockId
        if(existByUnitAndStock(dto.unitId(), dto.stockId())){
            throw new AlreadyExistsException("Stock unit with unit id " + dto.unitId() +
                    " and stock id " + dto.stockId() + " already exists");
        }

        // Create new StockUnit entity
        StockUnit unit = new StockUnit();
        unit.setUnit(ref(Unit.class, dto.unitId()));
        unit.setStock(ref(Stock.class, dto.stockId()));
        unit.setCapacity(dto.capacity());
        unit.setGrossWeight(dto.grossWeight());
        unit.setNetWeight(dto.netWeight());
        unit.setCoefficient(dto.coefficient());
        unit.setMainUnit(dto.mainUnit());
        log.info("Unit: save id: {}", dto);
        saveWithCreatePrivilege(businessOperation, unit);
    }

    @Transactional
    public void update(UUID id, StockUnitUpdateDto incoming) {
        // Find current entity
        StockUnit current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Stock unit not found: " + id));
        //base
        JsonNullableUtils.changeIfPresent(incoming.capacity(), current::setCapacity);
        JsonNullableUtils.changeIfPresent(incoming.mainUnit(), current::setMainUnit);
        JsonNullableUtils.changeIfPresent(incoming.grossWeight(), current::setGrossWeight);
        JsonNullableUtils.changeIfPresent(incoming.netWeight(), current::setNetWeight);
        JsonNullableUtils.changeIfPresent(incoming.coefficient(), current::setCoefficient);
        //ref
        applyReferenceIfPresent(incoming.unitId(), Unit.class, current::setUnit);

        saveWithCreatePrivilege(businessOperation, current);
    }


    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    @Transactional
    public List<StockUnit> saveAll(List<StockUnit> units) {
        return stockUnitRepository.saveAll(units);
    }

    // -----------------------------BUSINESS OPERATION --------------------------------


    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    private boolean existByUnitAndStock(UUID unitId, UUID stockId) {
        return stockUnitRepository.existsByUnit_IdAndStock_Id(unitId, stockId);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
