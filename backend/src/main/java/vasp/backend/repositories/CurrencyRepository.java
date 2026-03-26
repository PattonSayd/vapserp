package vasp.backend.repositories;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.Currency;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;

@Repository
public interface CurrencyRepository extends BaseRepository<Currency> {
    boolean existsByCode(String code);

    Optional<Currency> findByCode(String code);
}
