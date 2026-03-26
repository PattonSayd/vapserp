package vasp.backend.repositories.security;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.security.user.UserGroup;

import java.util.UUID;

@Repository
public interface UserGroupRepository extends JpaRepository<UserGroup, UUID>, JpaSpecificationExecutor<UserGroup> {


    Boolean existsByName(String name);
}
