package vasp.backend.service.security;


import org.springframework.stereotype.Service;
import vasp.backend.entities.security.UserPredicates;
import vasp.backend.repositories.security.UserPredicateRepository;

import java.util.List;
import java.util.UUID;

@Service
public class UserPredicateService {


    private final UserPredicateRepository userPredicateRepository;


    public UserPredicateService(UserPredicateRepository userPredicateRepository) {
        this.userPredicateRepository = userPredicateRepository;
    }

    public List<UserPredicates> getAllUserPredicatesByUserId(UUID userId, String moduleName) {
        return userPredicateRepository.findByUserIdAndModuleName(userId, moduleName);
    }

}
