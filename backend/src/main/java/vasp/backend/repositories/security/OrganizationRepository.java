package vasp.backend.repositories.security;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.Organization;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface OrganizationRepository extends JpaRepository<Organization, UUID> {
    
    Optional<Organization> findByName(String name);
    
    boolean existsByName(String name);
    
    boolean existsBySchemaName(String schemaName);
}