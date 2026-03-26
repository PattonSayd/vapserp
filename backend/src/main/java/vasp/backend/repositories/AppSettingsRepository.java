package vasp.backend.repositories;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.AppSettings;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;

@Repository
public interface AppSettingsRepository extends BaseRepository<AppSettings> {
    
    /**
     * Find the first (and typically only) app settings record for the current tenant.
     * Each tenant should have only one settings record.
     */
    Optional<AppSettings> findFirstByDeletedFalse();
}
