package vasp.backend.repositories;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.Project;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface ProjectRepository extends BaseRepository<Project> {
    boolean existsByName(String name);
}
