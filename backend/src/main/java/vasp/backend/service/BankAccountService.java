package vasp.backend.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.BankAccountDto;
import vasp.backend.dto.CashAccountDto;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.entities.BankAccount;
import vasp.backend.entities.CashAccount;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.BankAccountRepository;
import vasp.backend.repositories.CashAccountRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.UUID;


@Slf4j
@Service
public class BankAccountService extends BaseService<BankAccount, BankAccountRepository> {

    private static final String businessOperation = ModuleItemEnum.CASHBOX_TRANSACTION_LEDGER.name();


    public BankAccountService(BankAccountRepository repository, PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }



    @Transactional(readOnly = true)
    public Page<BankAccountDto> getAll(Specification<BankAccount> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification,pageable).map(BankAccountDto::fromEntity);
    }

    public BankAccountDto save(SingleStringRequestDTo singleStringRequestDTo){
        if(repository.existsByName(singleStringRequestDTo.name())){
            throw new AlreadyExistsException("Bank AccountDto with name " + singleStringRequestDTo.name() + " already exists");
        }

        BankAccount entity = repository.save(BankAccountDto.toEntity(singleStringRequestDTo.name()));
        //Entity->Dto
        return BankAccountDto.fromEntity(entity);
    }

    //---------------------------Action------------------------------------------------------
    /** Deletes a CashAccount by its ID if it exists and the user has the necessary privileges.
    * @param id UUID of the CashAccount to delete
    * @return true if the CashAccount was successfully deleted, false otherwise
    * @throws NotFoundException if the CashAccount with the given ID does not exist
    */
    public Boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation(),id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
