package vasp.backend.service;

import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.warehouse.WarehouseCreateDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.dto.warehouse.WarehouseUpdateDto;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.WarehouseRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;
import vasp.backend.validator.Validator;

import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

@Service
public class WarehouseService extends BaseService<Warehouse, WarehouseRepository> {

    private static final String businessOperation = ModuleItemEnum.WAREHOUSE_DEFINITION_CARD.name();
    private final EntityManager entityManager;
    private final Validator<WarehouseCreateDto> validator;

    public WarehouseService(PrivilegeService privilegeService,
                            UserService userService,
                            WarehouseRepository warehouseRepository,
                            EntityManager entityManager,
                            Validator<WarehouseCreateDto> validator) {
        super(warehouseRepository, privilegeService, userService);
        this.entityManager = entityManager;
        this.validator = validator;
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<WarehouseDto> getAll(Specification<Warehouse> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(WarehouseDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<WarehouseDto> findById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(WarehouseDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public void save(WarehouseCreateDto warehouseDto) {
        /// Validate
        validator.validate(warehouseDto);
        //Dto->Entity
        Warehouse warehouse = WarehouseCreateDto.toEntity(warehouseDto);
        //ref
        warehouse.setResponsibilityCenter(ref(ResponsibilityCenter.class, warehouseDto.responsibilityCenterId()));
        //save
        saveWithCreatePrivilege(businessOperation, warehouse);
    }

    public void update(UUID id, WarehouseUpdateDto patch) {
        // Find current entity
        Warehouse current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Main group not found: " + id));
        //base
        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        JsonNullableUtils.changeIfPresent(patch.type(), current::setType);
        JsonNullableUtils.changeIfPresent(patch.telNumber(), current::setTelNumber);
        JsonNullableUtils.changeIfPresent(patch.address(), current::setAddress);
        JsonNullableUtils.changeIfPresent(patch.longitude(), current::setLongitude);
        JsonNullableUtils.changeIfPresent(patch.longitude(), current::setLatitude);
        JsonNullableUtils.changeIfPresent(patch.totalArea(), current::setTotalArea);
        JsonNullableUtils.changeIfPresent(patch.totalVolume(), current::setTotalVolume);
        JsonNullableUtils.changeIfPresent(patch.warehouseEnum(), current::setWarehouseEnum);
        //ref
        applyReferenceIfPresent(patch.responsibilityCenterId(), ResponsibilityCenter.class, current::setResponsibilityCenter);
        //Save
        saveWithCreatePrivilege(businessOperation, current);
    }

    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }
    //---------------------------BUSINESS OPERATION--------------------------------------------------

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existByName(String name) {
        return repository.existsByName(name);
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}

