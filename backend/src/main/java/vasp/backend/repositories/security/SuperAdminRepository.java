package vasp.backend.repositories.security;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.security.SuperAdmin;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface SuperAdminRepository extends JpaRepository<SuperAdmin, UUID> {
    
    Optional<SuperAdmin> findByUsername(String username);
    
    boolean existsByUsername(String username);
}