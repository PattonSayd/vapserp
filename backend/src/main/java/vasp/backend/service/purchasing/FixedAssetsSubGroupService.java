package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.purchasing.fixedAssetsSubGroup.FixedAssetsSubGroupCreateDto;
import vasp.backend.dto.purchasing.fixedAssetsSubGroup.FixedAssetsSubGroupDto;
import vasp.backend.dto.purchasing.fixedAssetsSubGroup.FixedAssetsSubGroupUpdateDto;
import vasp.backend.entities.purchasing.FixedAssetsMainGroup;
import vasp.backend.entities.purchasing.FixedAssetsSubGroup;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.FixedAssetsSubGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class FixedAssetsSubGroupService extends BaseService<FixedAssetsSubGroup, FixedAssetsSubGroupRepository> {

    private static final String businessOperation = "";

    private final EntityManager entityManager;

    public FixedAssetsSubGroupService(
            FixedAssetsSubGroupRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager
    ) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<FixedAssetsSubGroupDto> getAll(Specification<FixedAssetsSubGroup> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(FixedAssetsSubGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<FixedAssetsSubGroupDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(FixedAssetsSubGroupDto::fromEntity);
    }

    @Transactional
    public CardResponseDto save(FixedAssetsSubGroupCreateDto dto) {
        FixedAssetsSubGroup entity = FixedAssetsSubGroupCreateDto.toEntity(
                dto,
                ref(FixedAssetsMainGroup.class, dto.mainGroupId())
        );

        FixedAssetsSubGroup saved = saveWithCreatePrivilege(businessOperation, entity);
        return new CardResponseDto(
                saved.getId(),
                saved.getName()
        );
    }

    @Transactional
    public void update(UUID id, FixedAssetsSubGroupUpdateDto patch) {
        FixedAssetsSubGroup current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("FixedAssetsSubGroup not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        JsonNullableUtils.changeIfPresent(patch.mainGroupId(), val -> current.setMainGroup(ref(FixedAssetsMainGroup.class, val)));

        repository.save(current);
    }

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID id) {
        return repository.existsById(id);
    }
}
