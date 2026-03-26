package vasp.backend.service.security;

import io.micrometer.common.lang.Nullable;
import org.springframework.context.annotation.Lazy;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.RoleDto;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.security.role.RoleCreateDto;
import vasp.backend.dto.security.role.RoleModuleDto;
import vasp.backend.entities.security.Role;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.security.RoleRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.springframework.data.jpa.domain.Specification.where;

@Service
public class RoleService {

    private final RoleRepository roleRepository;
    private final PrivilegeService privilegeService;

    public RoleService(RoleRepository roleRepository, @Lazy PrivilegeService privilegeService) {
        this.roleRepository = roleRepository;
        this.privilegeService = privilegeService;
    }

    @Transactional
    public RoleDto create(RoleCreateDto dto) {

        Role role = new Role();

        if (dto.id() != null && roleRepository.existsById(dto.id())) {
            role = RoleDto.toEntity(findById(dto.id()));
        } else {
            if (!roleRepository.findByName(dto.name()).isEmpty()) {
                throw new AlreadyExistsException("Role with name " + dto.name() + " already exists");
            }
        }

        role.setName(dto.name());

        var entity = roleRepository.save(role);
        privilegeService.createOrUpdateList(dto.modules(), entity.getId());
        List<RoleModuleDto> modules = privilegeService.getAllModulesByRoleId(entity.getId());

        return RoleDto.fromEntity(entity, modules);

    }

    @Transactional(readOnly = true)
    public Optional<Role> checkIfExists(SingleStringRequestDTo dto) {
        return roleRepository.findOne_ByName((dto.name()));
    }

    @Transactional(readOnly = true)
    public RoleDto findById(UUID id) {
        return roleRepository.findById(id).map(r -> {
                    List<RoleModuleDto> modules = privilegeService.getAllModulesByRoleId(r.getId());
                    return RoleDto.fromEntity(r, modules);
                })
                .orElseThrow(() -> new NotFoundException("Role not found with id: " + id));
    }

    @Transactional(readOnly = true)
    public Page<RoleDto> getAll(@Nullable Specification<Role> extra, Pageable page) {
        Specification<Role> spec = where(extra);
        return roleRepository.findAll(spec, page).map(r -> RoleDto.fromEntity(r, List.of()));
    }

    @Transactional(readOnly = true)
    public boolean existsById(UUID uuid) {
        return roleRepository.existsById(uuid);
    }

    public RoleDto getModules() {
        List<RoleModuleDto> modules = privilegeService.getAllModules();
        return RoleDto.fromEntity(new Role(), modules);
    }
}
