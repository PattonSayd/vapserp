package vasp.backend.repositories.security;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.security.FieldPermission;

import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;

@Repository
public interface FieldPermissionRepository extends JpaRepository<FieldPermission, UUID> {

    Optional<FieldPermission> findByDocNameAndFieldName(String docName, String fieldName);

    List<FieldPermission> findByDocNameInAndFieldNameIn(Set<String> docNames, Set<String> fieldNames);

}
