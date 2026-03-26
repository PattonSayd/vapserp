package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.purchasing.fixedAssetsAccountingGroup.FixedAssetsAccountingGroupCreateDto;
import vasp.backend.dto.purchasing.fixedAssetsAccountingGroup.FixedAssetsAccountingGroupDto;
import vasp.backend.dto.purchasing.fixedAssetsAccountingGroup.FixedAssetsAccountingGroupUpdateDto;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.purchasing.FixedAssetsAccountingGroup;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.FixedAssetsAccountingGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class FixedAssetsAccountingGroupService extends BaseService<FixedAssetsAccountingGroup, FixedAssetsAccountingGroupRepository> {

    private static final String businessOperation = "";

    private final EntityManager entityManager;

    public FixedAssetsAccountingGroupService(
            FixedAssetsAccountingGroupRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager
    ) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<FixedAssetsAccountingGroupDto> getAll(Specification<FixedAssetsAccountingGroup> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(FixedAssetsAccountingGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<FixedAssetsAccountingGroupDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(FixedAssetsAccountingGroupDto::fromEntity);
    }

    @Transactional
    public CardResponseDto save(FixedAssetsAccountingGroupCreateDto dto) {
        FixedAssetsAccountingGroup entity = FixedAssetsAccountingGroupCreateDto.toEntity(
                null,
                dto,
                ref(AccountingAccount.class, dto.fixedAssetAccountId()),
                ref(AccountingAccount.class, dto.depreciationExpenseAccountId()),
                ref(AccountingAccount.class, dto.salesProfitAccountId())
        );

        FixedAssetsAccountingGroup saved = saveWithCreatePrivilege(businessOperation, entity);
        return new CardResponseDto(
                saved.getId(),
                saved.getName()
        );
    }

    @Transactional
    public void update(UUID id, FixedAssetsAccountingGroupUpdateDto patch) {
        FixedAssetsAccountingGroup current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("FixedAssetsAccountingGroup not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        JsonNullableUtils.changeIfPresent(patch.fixedAssetAccountId(), val -> current.setFixedAssetAccount(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.depreciationExpenseAccountId(), val -> current.setDepreciationExpenseAccount(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.salesProfitAccountId(), val -> current.setSalesProfitAccount(ref(AccountingAccount.class, val)));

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

    public boolean existsByName(String name) {
        return repository.existsByName(name);
    }
}
