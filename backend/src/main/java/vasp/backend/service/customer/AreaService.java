package vasp.backend.service.customer;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.area.AreaCreateDto;
import vasp.backend.dto.area.AreaDto;
import vasp.backend.dto.area.AreaUpdateDto;
import vasp.backend.entities.area.Area;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.AreaRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;


@Service
public class AreaService extends BaseService<Area, AreaRepository> {

    private static final String businessOperation = ModuleItemEnum.ADDRESS_DEFINITION_CARD.name();

    private final EntityManager entityManager;

    public AreaService(AreaRepository repository, PrivilegeService privilegeService, UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<AreaDto> getAll(Specification<Area> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(AreaDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<AreaDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(AreaDto::fromEntity);
    }

    public boolean existsByCode(String name) {
        return repository.existsByCode(name);
    }

    @Transactional
    public AreaDto save(AreaCreateDto areaCreateDto) {
        Area area = new Area();
        area.setParentId(areaCreateDto.parentId() != null ? ref(Area.class, areaCreateDto.parentId()).getId() : null);
        area.setName(areaCreateDto.name());
        area.setCode(areaCreateDto.code());
        area.setDescription(areaCreateDto.description());
        area.setAreaType(areaCreateDto.areaType());


        var saved = saveWithCreatePrivilege(businessOperation, area);
        return AreaDto.fromEntity(saved);
    }

    @Transactional
    public void update(UUID id, AreaUpdateDto patch) {
        Area current = repository.findById(id).orElseThrow(() -> new NotFoundException("Area not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        JsonNullableUtils.changeIfPresent(patch.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(patch.areaType(), current::setAreaType);
        JsonNullableUtils.changeIfPresent(patch.description(), current::setDescription);
        JsonNullableUtils.changeIfPresent(patch.parentId(), current::setParentId);
        //Save
        repository.save(current);
    }


    public boolean deleteArea(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return "";
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
