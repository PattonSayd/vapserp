package vasp.backend.repositories.expense;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.Expense;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;

@Repository
public interface ExpenseRepository extends BaseRepository<Expense> {

    List<Expense> findByName(String name);

    boolean existsByName(String name);

    boolean existsByCode(String code);
}
