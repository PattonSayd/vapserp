package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.AssignedDepartment;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface AssignedDepartmentRepository extends BaseRepository<AssignedDepartment> {
    boolean existsByCode(String code);
}
