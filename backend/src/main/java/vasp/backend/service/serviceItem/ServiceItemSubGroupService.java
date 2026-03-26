package vasp.backend.service.serviceItem;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.serviceItem.ServiceItemSubGroupCreateDto;
import vasp.backend.dto.serviceItem.ServiceItemSubGroupDto;
import vasp.backend.entities.productService.ServiceItemMainGroup;
import vasp.backend.entities.productService.ServiceItemSubGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.productService.ServiceItemSubGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class ServiceItemSubGroupService extends BaseService<ServiceItemSubGroup, ServiceItemSubGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.PRODUCT_DEFINITION_CARD.name();
    private final FieldPermissionService fieldPermissionService;
    private final UserService userService;
    private final ServiceItemSubGroupRepository serviceItemSubGroupRepository;
    private final EntityManager entityManager;

    public ServiceItemSubGroupService(
            PrivilegeService privilegeService,
            FieldPermissionService fieldPermissionService,
            UserService userService, ServiceItemSubGroupRepository productServiceSubGroupRepository, EntityManager entityManager) {
        super(productServiceSubGroupRepository, privilegeService, userService);
        this.fieldPermissionService = fieldPermissionService;
        this.userService = userService;
        this.serviceItemSubGroupRepository = productServiceSubGroupRepository;
        this.entityManager = entityManager;
    }
    //-------------------------------Read ------------------------------------------------

    @Transactional
    public Page<ServiceItemSubGroupDto> getAll(Specification<ServiceItemSubGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification,pageable).map(ServiceItemSubGroupDto::fromEntity);
    }

    @Transactional
    public Optional<ServiceItemSubGroupDto> findById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id,null).map(ServiceItemSubGroupDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public ServiceItemSubGroupDto save(ServiceItemSubGroupCreateDto dto) {

        ServiceItemSubGroup mainGroup = new ServiceItemSubGroup();
        mainGroup.setName(dto.name());
        mainGroup.setMainGroup(ref(ServiceItemMainGroup.class,dto.mainGroupId()));

        var saved = saveWithCreatePrivilege(businessOperation, mainGroup);
        return ServiceItemSubGroupDto.fromEntity(saved);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    public ServiceItemSubGroupDto update(UUID id, String name) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setName(name);
        }).map(ServiceItemSubGroupDto::fromEntity).orElseThrow(() -> new IllegalArgumentException("Service Item Sub Group not found: " + id));
    }

    //---------------------------Business Operation------------------------------------------------------

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}