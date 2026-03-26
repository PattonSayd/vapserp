package vasp.backend.repositories.expense;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.ExpenseMainGroup;
import vasp.backend.entities.ExpenseSubGroup;
import vasp.backend.repositories.security.BaseRepository;


@Repository
public interface ExpenseSubGroupRepository extends BaseRepository<ExpenseSubGroup> {

    boolean existsByName(String name);
}
