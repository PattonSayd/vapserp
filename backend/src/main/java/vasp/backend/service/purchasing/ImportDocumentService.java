package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.purchasing.importDocument.ImportDocumentCreateDto;
import vasp.backend.dto.purchasing.importDocument.ImportDocumentDto;
import vasp.backend.dto.purchasing.importDocument.ImportDocumentUpdateDto;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.importFiles.Customs;
import vasp.backend.entities.purchasing.ImportAccountingGroup;
import vasp.backend.entities.purchasing.ImportDocument;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.ImportDocumentRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class ImportDocumentService extends BaseService<ImportDocument, ImportDocumentRepository> {

    private static final String businessOperation = "";

    private final EntityManager entityManager;

    public ImportDocumentService(
            ImportDocumentRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager
    ) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<ImportDocumentDto> getAll(Specification<ImportDocument> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(ImportDocumentDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<ImportDocumentDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(ImportDocumentDto::fromEntity);
    }

    @Transactional
    public CardResponseDto save(ImportDocumentCreateDto dto) {
        ImportDocument entity = ImportDocumentCreateDto.toEntity(
                null,
                dto,
                ref(Customer.class, dto.customerId()),
                ref(Area.class, dto.departureCountryId()),
                ref(Customs.class, dto.customId()),
                ref(ImportAccountingGroup.class, dto.accountingGroupId())
        );

        ImportDocument saved = saveWithCreatePrivilege(businessOperation, entity);
        return new CardResponseDto(
                saved.getId(),
                saved.getCode()
        );
    }

    @Transactional
    public void update(UUID id, ImportDocumentUpdateDto patch) {
        ImportDocument current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("ImportDocument not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        JsonNullableUtils.changeIfPresent(patch.description(), current::setDescription);
        JsonNullableUtils.changeIfPresent(patch.customerId(), val -> current.setCustomer(ref(Customer.class, val)));
        JsonNullableUtils.changeIfPresent(patch.departureCountryId(), val -> current.setDepartureCountry(ref(Area.class, val)));
        JsonNullableUtils.changeIfPresent(patch.customId(), val -> current.setCustoms(ref(Customs.class, val)));
        JsonNullableUtils.changeIfPresent(patch.accountingGroupId(), val -> current.setAccountingGroup(ref(ImportAccountingGroup.class, val)));
        JsonNullableUtils.changeIfPresent(patch.expenseDistributionCriteria(), current::setExpenseDistributionCriteria);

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

    public boolean existsByCode(String code) {
        return repository.existsByCode(code);
    }
}
