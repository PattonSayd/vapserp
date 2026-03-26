package vasp.backend.repositories;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.CashAccount;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface CashAccountRepository extends BaseRepository<CashAccount>, JpaSpecificationExecutor<CashAccount> {

    boolean existsByName(String name);
}
