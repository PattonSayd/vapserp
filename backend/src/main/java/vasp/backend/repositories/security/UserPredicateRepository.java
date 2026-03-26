package vasp.backend.repositories.security;

import vasp.backend.entities.security.UserPredicates;

import java.util.List;
import java.util.UUID;

public interface UserPredicateRepository extends BaseRepository<UserPredicates> {

    List<UserPredicates> findByUserIdAndModuleName(UUID userId, String moduleName);

}
