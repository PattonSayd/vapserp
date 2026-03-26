package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.ClosingReason;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ClosingReasonRepository extends BaseRepository<ClosingReason> {
    Optional<ClosingReason> findByName(String name);
}

