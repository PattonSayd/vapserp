package vasp.backend.repositories;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.BankAccount;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface BankAccountRepository extends BaseRepository<BankAccount>, JpaSpecificationExecutor<BankAccount> {

    boolean existsByName(String name);
}
