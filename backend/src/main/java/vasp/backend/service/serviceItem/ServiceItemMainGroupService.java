package vasp.backend.service.serviceItem;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.serviceItem.ServiceItemMainGroupDto;
import vasp.backend.entities.productService.ServiceItemMainGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.productService.ServiceItemMainGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;


@Service
public class ServiceItemMainGroupService extends BaseService<ServiceItemMainGroup, ServiceItemMainGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.SERVICE_MAIN_GROUP_CARD.name();
    private final FieldPermissionService fieldPermissionService;
    private final UserService userService;
    private final ServiceItemMainGroupRepository serviceItemMainGroupRepository;

    public ServiceItemMainGroupService(PrivilegeService privilegeService,
                                       FieldPermissionService fieldPermissionService,
                                       UserService userService,
                                       ServiceItemMainGroupRepository serviceItemMainGroupRepository) {
        super(serviceItemMainGroupRepository, privilegeService, userService);
        this.fieldPermissionService = fieldPermissionService;
        this.userService = userService;
        this.serviceItemMainGroupRepository = serviceItemMainGroupRepository;
    }

    //-------------------------------Read ------------------------------------------------
    @Transactional
    public Page<ServiceItemMainGroupDto> getAll(Specification<ServiceItemMainGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(ServiceItemMainGroupDto::fromEntity);
    }

    @Transactional
    public Optional<ServiceItemMainGroupDto> findById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(ServiceItemMainGroupDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public ServiceItemMainGroupDto save(String name) {

        ServiceItemMainGroup mainGroup = new ServiceItemMainGroup();
        mainGroup.setName(name);

        var saved = saveWithCreatePrivilege(businessOperation, mainGroup);
        return ServiceItemMainGroupDto.fromEntity(saved);
    }

    public ServiceItemMainGroupDto updateMainGroup(UUID id, String name) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setName(name);
        }).map(ServiceItemMainGroupDto::fromEntity).orElseThrow(() -> new IllegalArgumentException("Service-Item Main Group not found: " + id));
    }


    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
