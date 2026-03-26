package vasp.backend.repositories.security;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.security.Privilege;

import java.util.List;
import java.util.Set;
import java.util.UUID;

@Repository
public interface PrivilegeRepository extends JpaRepository<Privilege, UUID> {
    boolean existsByRole_IdAndModule_Id(UUID roleId, UUID moduleId);


    List<Privilege> findByModule_NameAndRole_Id(String moduleName, UUID roleId);

    @Query("SELECT p FROM Privilege p WHERE p.role.id = :roleId AND p.module.id = :moduleId")
    Privilege findByRoleAndModuleIds(@Param("roleId") UUID roleId, @Param("moduleId") UUID moduleId);

    List<Privilege> findByRoleIdInAndModuleIdIn(Set<UUID> roleIds, Set<UUID> moduleIds);

    List<Privilege> findByRoleId(UUID roleId);


}
