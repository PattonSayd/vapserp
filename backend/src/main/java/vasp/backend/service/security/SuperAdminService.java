package vasp.backend.service.security;

import jakarta.annotation.PostConstruct;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import vasp.backend.entities.security.SuperAdmin;
import vasp.backend.repositories.security.SuperAdminRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Service for managing SuperAdmin entities
 */
@Service
public class SuperAdminService {

    private final SuperAdminRepository superAdminRepository;
    private final PasswordEncoder passwordEncoder;

    public SuperAdminService(SuperAdminRepository superAdminRepository, PasswordEncoder passwordEncoder) {
        this.superAdminRepository = superAdminRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @PostConstruct
    public void initializeDefaultSuperAdmin() {
        // Create default root super admin if none exists
        if (!superAdminRepository.existsByUsername("root")) {
            SuperAdmin rootAdmin = new SuperAdmin();
            rootAdmin.setUsername("root");
            rootAdmin.setPassword(passwordEncoder.encode("admin123"));
            rootAdmin.setEmail("admin@vasp.com");
            rootAdmin.setFullName("Root Administrator");
            rootAdmin.setActive(true);
            superAdminRepository.save(rootAdmin);
        }
    }

    public Optional<SuperAdmin> findByUsername(String username) {
        return superAdminRepository.findByUsername(username);
    }

    public boolean validateCredentials(String username, String password) {
        return findByUsername(username)
                .filter(SuperAdmin::isActive)
                .map(admin -> passwordEncoder.matches(password, admin.getPassword()))
                .orElse(false);
    }

    public SuperAdmin createSuperAdmin(String username, String password, String email, String fullName) {
        if (superAdminRepository.existsByUsername(username)) {
            throw new RuntimeException("SuperAdmin with username already exists");
        }

        SuperAdmin superAdmin = new SuperAdmin();
        superAdmin.setUsername(username);
        superAdmin.setPassword(passwordEncoder.encode(password));
        superAdmin.setEmail(email);
        superAdmin.setFullName(fullName);
        superAdmin.setActive(true);

        return superAdminRepository.save(superAdmin);
    }

    public List<SuperAdmin> findAll() {
        return superAdminRepository.findAll();
    }

    public void deleteSuperAdmin(UUID id) {
        superAdminRepository.deleteById(id);
    }
}