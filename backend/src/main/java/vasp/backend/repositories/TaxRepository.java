package vasp.backend.repositories;

import vasp.backend.entities.tax.Tax;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;

public interface TaxRepository extends BaseRepository<Tax> {

    List<Tax> findByName(String name);

    boolean existsByName(String name);
}
