package vasp.backend.config;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.context.annotation.Bean;
import org.springframework.dao.DataAccessException;
import org.springframework.data.domain.AuditorAware;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import vasp.backend.entities.User;
import vasp.backend.repositories.security.UserRepository;

import java.util.Optional;
import java.util.UUID;

@Component("auditorAware")
public class SecurityAuditorAware implements AuditorAware<User> {

    private final UserRepository userRepository;

    private static final String PUBLIC_TENANT = "public";

    @PersistenceContext
    private EntityManager em;

    @Bean
    public org.springframework.data.auditing.DateTimeProvider auditingDateTimeProvider() {
        return () -> java.util.Optional.of(java.time.Instant.now());
    }

    public SecurityAuditorAware(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public Optional<User> getCurrentAuditor() {

        String tenant = TenantContext.getCurrentTenant();
        boolean isPublic = (tenant == null) || PUBLIC_TENANT.equalsIgnoreCase(tenant);

        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated()) return Optional.empty();
        // Avoid DB lookups during early bootstrap/initialize when tables may not exist
        String username = auth.getName();

        if (username == null || username.isBlank() || "anonymousUser".equalsIgnoreCase(username)) {
            return Optional.empty();
        }
        try {
            User usr = null;
            if (!isPublic) {

                Optional<String> userIdOptional = auth.getAuthorities().stream()
                        .filter(grantedAuthority -> grantedAuthority.getAuthority().startsWith("USER_"))
                        .findFirst()
                        .map(grantedAuthority -> grantedAuthority.getAuthority().replace("USER_", ""));

                if(userIdOptional.isPresent()) {
                    return Optional.of(em.getReference(User.class, UUID.fromString(userIdOptional.get())));
                }
                usr = userRepository.findByUsername(username).orElse(null);
            }
            return usr == null ? Optional.empty() : Optional.of(usr);
        } catch (DataAccessException ex) {
            // Table might not exist yet during initialize; skip auditing
            return Optional.empty();
        }
    }
}
