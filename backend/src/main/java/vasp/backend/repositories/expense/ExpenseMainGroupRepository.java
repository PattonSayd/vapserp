package vasp.backend.repositories.expense;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.ExpenseMainGroup;
import vasp.backend.repositories.security.BaseRepository;


@Repository
public interface ExpenseMainGroupRepository extends BaseRepository<ExpenseMainGroup> {

    boolean existsByName(String name);
}
