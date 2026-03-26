package vasp.backend.service.stock.batch;

import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.batch.BatchCreateDto;
import vasp.backend.dto.stock.batch.BatchReadDto;
import vasp.backend.dto.stock.batch.BatchUpdateDto;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.stock.Stock;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.BatchRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

@Service
public class BatchService extends BaseService<Batch, BatchRepository> {

    private static final String businessOperation = "STOCK_MANUFACTURERS";

    private final EntityManager entityManager;

    public BatchService(BatchRepository repository,
                        PrivilegeService privilegeService,
                        UserService userService,
                        EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    /* ------------------------------- Read -------------------------------- */

    @Transactional(readOnly = true)
    public Page<BatchReadDto> getAll(Specification<Batch> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(BatchReadDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<BatchReadDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(BatchReadDto::fromEntity);
    }

    @Transactional
    public void save(BatchCreateDto dto) {

        if(repository.existsByCode(dto.code())){
            throw new AlreadyExistsException("Batch with the same code already exists");
        }

        Batch batch = BatchCreateDto.toEntity(dto, ref(Stock.class, dto.productId()));
        /// save entity
        saveWithCreatePrivilege(businessOperation, batch);
    }

    @Transactional
    public void update(UUID id, BatchUpdateDto dto) {

        Batch current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Batch  not found: " + id));

        // 🔤 Basic fields
        JsonNullableUtils.changeIfPresent(dto.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(dto.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(dto.manufacturerDate(), current::setManufacturerDate);
        JsonNullableUtils.changeIfPresent(dto.expireDate(), current::setExpireDate);
        JsonNullableUtils.changeIfPresent(dto.description(), current::setDescription);
        JsonNullableUtils.changeIfPresent(dto.grossWeight(), current::setGrossWeight);
        JsonNullableUtils.changeIfPresent(dto.netWeight(), current::setNetWeight);
        JsonNullableUtils.changeIfPresent(dto.width(), current::setWidth);
        JsonNullableUtils.changeIfPresent(dto.length(), current::setLength);
        JsonNullableUtils.changeIfPresent(dto.height(), current::setHeight);
        JsonNullableUtils.changeIfPresent(dto.gravity(), current::setGravity);
        JsonNullableUtils.changeIfPresent(dto.customCode1(), current::setCustomCode1);
        JsonNullableUtils.changeIfPresent(dto.customCode2(), current::setCustomCode2);
        JsonNullableUtils.changeIfPresent(dto.customCode3(), current::setCustomCode3);
        JsonNullableUtils.changeIfPresent(dto.customCode4(), current::setCustomCode4);
        JsonNullableUtils.changeIfPresent(dto.customCode5(), current::setCustomCode5);
        JsonNullableUtils.changeIfPresent(dto.customCode6(), current::setCustomCode6);
        JsonNullableUtils.changeIfPresent(dto.customCode7(), current::setCustomCode7);
        JsonNullableUtils.changeIfPresent(dto.customCode8(), current::setCustomCode8);
        JsonNullableUtils.changeIfPresent(dto.customCode9(), current::setCustomCode9);
        JsonNullableUtils.changeIfPresent(dto.customCode10(), current::setCustomCode10);
        // 🔗 Entity references
        applyReferenceIfPresent(dto.productId(), Stock.class, current::setStock);
        /// save entity
        repository.save(current);
    }

    private <T, E> void applyReferenceIfPresent(JsonNullable<T> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    /* ------------------------------- Actions -------------------------------- */
    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    /* ------------------------------- Helpers -------------------------------- */

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean checkBatchCode(String code) {
        return repository.existsByCode(code);
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}

