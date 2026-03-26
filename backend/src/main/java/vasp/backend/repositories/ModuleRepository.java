package vasp.backend.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.module.Module;

import java.util.List;
import java.util.Set;
import java.util.UUID;

@Repository
public interface ModuleRepository extends JpaRepository<Module, UUID> {

    List<Module> findAllByParent_IdOrderByOrderNumberAsc(UUID moduleId);

    // Custom query methods to find modules by order number
    List<Module> findAllByOrderByOrderNumberAsc();

    List<Module> findAllByOrderByOrderNumberDesc();

    Module findByName(String name);

    List<Module> findAllByTypeIsIn(Set<String> types);
}
