package vasp.backend.repositories;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.area.Area;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;
import java.util.UUID;


@Repository
public interface AccountingRepository extends BaseRepository<AccountingAccount> {

}
