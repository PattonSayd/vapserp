package vasp.backend.service.customer;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.customer.storeBranch.StoreBranchCreateDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchUpdateDto;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;
import vasp.backend.entities.employee.Employee;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.customer.StoreBranchRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;


@Service
public class StoreBranchService extends BaseService<StoreBranch, StoreBranchRepository> {
    private static final String businessOperation = ModuleItemEnum.CUSTOMER_DEFINITION_CARD.name();
    private final EntityManager entityManager;

    public StoreBranchService(
            StoreBranchRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<StoreBranchDto> getAll(Specification<StoreBranch> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(StoreBranchDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<StoreBranchDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(StoreBranchDto::fromEntity);
    }

    public boolean existsByCode(String code) {
        return repository.existsByCodeIgnoreCase(code);
    }

    //---------------------------Action------------------------------------------------------

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public StoreBranchDto save(StoreBranchCreateDto incoming) {
        StoreBranch storeBranch = new StoreBranch();
        storeBranch.setName(incoming.name());
        storeBranch.setCode(incoming.code());
        storeBranch.setTin(incoming.tin());
        storeBranch.setRepresentative(incoming.representativeId() != null ? ref(Employee.class, incoming.representativeId()) : null);
        storeBranch.setRegion(incoming.regionId() != null ? ref(Area.class, incoming.regionId()) : null);
        storeBranch.setCustomer(incoming.customerId() != null ? ref(Customer.class, incoming.customerId()) : null);

        var saved = saveWithCreatePrivilege(businessOperation, storeBranch);
        return StoreBranchDto.fromEntity(saved);
    }

    @Transactional
    public void update(UUID id, StoreBranchUpdateDto dto) {
        StoreBranch branch = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Store branch not found: " + id));

        // 🔤 Basic fields
        JsonNullableUtils.changeIfPresent(dto.name(), branch::setName);
        JsonNullableUtils.changeIfPresent(dto.code(), branch::setCode);
        JsonNullableUtils.changeIfPresent(dto.tin(), branch::setTin);

        // 🔗 Entity references
        applyReferenceIfPresent(dto.representativeId(), Employee.class, branch::setRepresentative);
        applyReferenceIfPresent(dto.regionId(), Area.class, branch::setRegion);
        applyReferenceIfPresent(dto.customerId(), Customer.class, branch::setCustomer);

        repository.save(branch);
    }

    private <T, E> void applyReferenceIfPresent(JsonNullable<T> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
