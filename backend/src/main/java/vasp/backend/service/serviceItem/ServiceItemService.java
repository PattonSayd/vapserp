package vasp.backend.service.serviceItem;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.serviceItem.ServiceItemCreateDto;
import vasp.backend.dto.serviceItem.ServiceItemDto;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.productService.ServiceItem;
import vasp.backend.entities.productService.ServiceItemMainGroup;
import vasp.backend.entities.productService.ServiceItemSubGroup;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.productService.ServiceItemRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;


@Service
public class ServiceItemService extends BaseService<ServiceItem, ServiceItemRepository> {

    private static final String businessOperation = ModuleItemEnum.SERVICE_DEFINITION_CARD.name();
    private final EntityManager entityManager;

    public ServiceItemService(PrivilegeService privilegeService,
                              FieldPermissionService fieldPermissionService,
                              UserService userService,
                              ServiceItemRepository serviceItemRepository, EntityManager entityManager) {
        super(serviceItemRepository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<ServiceItemDto> getAll(Specification<ServiceItem> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(ServiceItemDto::fromEntity);
    }


    public Optional<ServiceItemDto> findById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(ServiceItemDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }


    @Transactional
    public void save(ServiceItemCreateDto incoming) {

        ServiceItem serviceItem =  ServiceItemCreateDto.toEntity(incoming);
        serviceItem.setTax(ref(Tax.class,incoming.taxId()));
        serviceItem.setAccountingAccount(ref(AccountingAccount.class,incoming.accountId()));
        serviceItem.setMainGroup(ref(ServiceItemMainGroup.class,incoming.mainGroupId()));
        serviceItem.setSubGroup(ref(ServiceItemSubGroup.class,incoming.subGroupId()));
        serviceItem.setUnit(ref(Unit.class,incoming.unitId()));

        saveWithCreatePrivilege(businessOperation, serviceItem);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    public ServiceItemDto updateMainGroup(UUID id, String name) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setName(name);
        }).map(ServiceItemDto::fromEntity).orElseThrow(() -> new IllegalArgumentException("Service-Item not found: " + id));
    }


    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existByCode(String code) {
        return repository.existsByCode(code);

    }
}
