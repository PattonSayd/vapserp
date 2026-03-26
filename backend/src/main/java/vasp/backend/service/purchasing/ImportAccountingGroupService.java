package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.purchasing.importAccountingGroup.ImportAccountingGroupCreateDto;
import vasp.backend.dto.purchasing.importAccountingGroup.ImportAccountingGroupDto;
import vasp.backend.dto.purchasing.importAccountingGroup.ImportAccountingGroupUpdateDto;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.purchasing.ImportAccountingGroup;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.ImportAccountingGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class ImportAccountingGroupService extends BaseService<ImportAccountingGroup, ImportAccountingGroupRepository> {

    private static final String businessOperation = "";

    private final EntityManager entityManager;

    public ImportAccountingGroupService(
            ImportAccountingGroupRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager
    ) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<ImportAccountingGroupDto> getAll(Specification<ImportAccountingGroup> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(ImportAccountingGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<ImportAccountingGroupDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(ImportAccountingGroupDto::fromEntity);
    }

    @Transactional
    public CardResponseDto save(ImportAccountingGroupCreateDto dto) {
        ImportAccountingGroup entity = ImportAccountingGroupCreateDto.toEntity(
                null,
                dto,
                ref(AccountingAccount.class, dto.freightExpenseId()),
                ref(AccountingAccount.class, dto.insuranceExpenseId()),
                ref(AccountingAccount.class, dto.customsExpenseId()),
                ref(AccountingAccount.class, dto.bankExpenseId()),
                ref(AccountingAccount.class, dto.otherExpense1Id()),
                ref(AccountingAccount.class, dto.otherExpense2Id()),
                ref(AccountingAccount.class, dto.otherExpense3Id()),
                ref(AccountingAccount.class, dto.otherExpense4Id()),
                ref(AccountingAccount.class, dto.otherExpense5Id())
        );

        ImportAccountingGroup saved = saveWithCreatePrivilege(businessOperation, entity);
        return new CardResponseDto(
                saved.getId(),
                saved.getName()
        );
    }

    @Transactional
    public void update(UUID id, ImportAccountingGroupUpdateDto patch) {
        ImportAccountingGroup current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("ImportAccountingGroup not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        JsonNullableUtils.changeIfPresent(patch.freightExpenseId(), val -> current.setFreightExpense(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.insuranceExpenseId(), val -> current.setInsuranceExpense(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.customsExpenseId(), val -> current.setCustomsExpense(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.bankExpenseId(), val -> current.setBankExpense(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.otherExpense1Id(), val -> current.setOtherExpense1(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.otherExpense2Id(), val -> current.setOtherExpense2(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.otherExpense3Id(), val -> current.setOtherExpense3(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.otherExpense4Id(), val -> current.setOtherExpense4(ref(AccountingAccount.class, val)));
        JsonNullableUtils.changeIfPresent(patch.otherExpense5Id(), val -> current.setOtherExpense5(ref(AccountingAccount.class, val)));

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
