package vasp.backend.service;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.repositories.AccountingRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class AccountingAccountService extends BaseService<AccountingAccount, AccountingRepository> {

    private static final String businessOperation = "";

    private final EntityManager entityManager;

    public AccountingAccountService(AccountingRepository repository, PrivilegeService privilegeService, UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }


    @Transactional(readOnly = true)
    public Page<NamedRef> getAll(Specification<AccountingAccount> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(res ->
                new NamedRef(res.getId(), res.getName())
        );
    }

    @Transactional(readOnly = true)
    public Optional<NamedRef> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(res ->
                new NamedRef(res.getId(), res.getName()));
    }


    @Transactional
    public NamedRef save(SingleStringRequestDTo incoming) {
        AccountingAccount acc = new AccountingAccount();
        acc.setName(incoming.name());
        var saved = saveWithCreatePrivilege(businessOperation, acc);
        return new NamedRef(saved.getId(), saved.getName());
    }


    public boolean deleteArea(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return "";
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
