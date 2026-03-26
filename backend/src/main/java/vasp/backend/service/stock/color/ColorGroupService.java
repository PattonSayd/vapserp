package vasp.backend.service.stock.color;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityNotFoundException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.color.ColorGroupDto;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.color.ColorGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
@Transactional
public class ColorGroupService extends BaseService<ColorGroup, ColorGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.PRODUCT_DEFINITION_CARD.name();
    private final ColorGroupRepository repository;
    private final EntityManager entityManager;
    private final ColorGroupRepository colorGroupRepository;

    public ColorGroupService(ColorGroupRepository repository, EntityManager entityManager, PrivilegeService privilegeService, UserService userService, ColorGroupRepository colorGroupRepository) {
        super(repository, privilegeService, userService);
        this.repository = repository;
        this.entityManager = entityManager;
        this.colorGroupRepository = colorGroupRepository;
    }

    //region ------------------------------- Read ----------------------------------
    @Transactional(readOnly = true)
    public Page<ColorGroupDto> getAll(Specification<ColorGroup> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                 .map(ColorGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<ColorGroupDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(ColorGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public ColorGroup findEntityById(UUID id) {
        return findByIdSecured(id, null).orElseThrow(() ->
                new EntityNotFoundException(businessOperation));
    }
    //endregion
    // ------------------------------- Actions --------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }


    public ColorGroupDto save(String name) {

        if(existByName(name)){
            throw new AlreadyExistsException("Color Group with name '" + name + "' already exists.");
        }

        ColorGroup s = new ColorGroup();
        s.setName(name);
        var saved = saveWithCreatePrivilege(businessOperation, s);
        return ColorGroupDto.fromEntity(saved);
    }

    public boolean existByName(String name) {
        return colorGroupRepository.existsByName(name);
    }


    public ColorGroupDto update(UUID id, SingleStringRequestDTo incoming) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setName(incoming.name());
        }).map(ColorGroupDto::fromEntity).orElseThrow(() -> new NotFoundException("Color Group not found: " + id));
    }
    // -----------------------------BUSINESS OPERATION --------------------------------
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
