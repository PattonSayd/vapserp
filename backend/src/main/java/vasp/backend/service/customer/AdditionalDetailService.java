package vasp.backend.service.customer;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.customer.AdditionalDetailDto;
import vasp.backend.entities.customer.AdditionalDetail;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.customer.AdditionalDetailRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class AdditionalDetailService extends BaseService<AdditionalDetail, AdditionalDetailRepository> {
    private static final String businessOperation = ModuleItemEnum.CUSTOMER_DEFINITION_CARD.name();


    public AdditionalDetailService(
            AdditionalDetailRepository repository,
            PrivilegeService privilegeService,
            UserService userService) {
        super(repository, privilegeService, userService);

    }

    //-------------------------------Read ------------------------------------------------
    @Transactional(readOnly = true)
    public Page<AdditionalDetailDto> getAll(Specification<AdditionalDetail> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(AdditionalDetailDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<AdditionalDetailDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(AdditionalDetailDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------
    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public AdditionalDetailDto save(AdditionalDetail AdditionalDetail) {
        var saved = saveWithCreatePrivilege(businessOperation, AdditionalDetail);
        return AdditionalDetailDto.fromEntity(saved);
    }

    @Transactional
    public AdditionalDetailDto update(UUID id, AdditionalDetail incoming) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setDetailValue(incoming.getDetailValue());
            existing.setDetailKey(incoming.getDetailKey());
        }).map(AdditionalDetailDto::fromEntity).orElseThrow(() -> new IllegalArgumentException(incoming.getClass().getName() + " not found: " + id));
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
