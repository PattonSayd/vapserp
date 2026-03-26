package vasp.backend.service.stock;

import com.github.fge.jsonpatch.JsonPatch;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.PatchSingleStringRequestDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;
import vasp.backend.entities.customer.CustomerMainGroup;
import vasp.backend.entities.stock.StockMainGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.StockMainGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

import static vasp.backend.util.JsonPatchUtil.applyAndValidate;

@Service
public class StockMainGroupService extends BaseService<StockMainGroup, StockMainGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.PRODUCT_DEFINITION_CARD.name();
    private final FieldPermissionService fieldPermissionService;
    private final UserService userService;
    private final StockMainGroupRepository stockMainGroupRepository;

    public StockMainGroupService(StockMainGroupRepository repository,
                                 PrivilegeService privilegeService,
                                 FieldPermissionService fieldPermissionService,
                                 UserService userService, StockMainGroupRepository stockMainGroupRepository) {
        super(repository, privilegeService, userService);
        this.fieldPermissionService = fieldPermissionService;
        this.userService = userService;
        this.stockMainGroupRepository = stockMainGroupRepository;
    }

    //-------------------------------Read ------------------------------------------------

    /// Retrieves a paginated list of StockMainGroupDto, applying security filters.
    /// @param searchSpecification Specification for filtering StockMainGroup entities
    /// @param pageable Pageable object for pagination information
    /// @return Page of StockMainGroupDto
    @Transactional(readOnly = true)
    public Page<StockMainGroupDto> getAll(Specification<StockMainGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification,pageable).map(StockMainGroupDto::fromEntity);
    }

    /// Retrieves a StockMainGroupDto by its ID, applying security filters.
    /// @param id UUID of the StockMainGroup to retrieve
    /// @return Optional containing the StockMainGroupDto if found and accessible, otherwise empty
    @Transactional(readOnly = true)
    public Optional<StockMainGroupDto> findById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id,null).map(StockMainGroupDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean deleteMainGroup(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public StockMainGroupDto save(String name) {

        var res = stockMainGroupRepository.existsByName(name);

        if(res)
        {
            throw new AlreadyExistsException("Stock Main Group with name {} already exist" + name);
        }

        StockMainGroup mainGroup = new StockMainGroup();
        mainGroup.setName(name);

        var saved = saveWithCreatePrivilege(businessOperation, mainGroup);
        return StockMainGroupDto.fromEntity(saved);
    }

    @Transactional
    public void updateMainGroup(UUID id, PatchSingleStringRequestDto patch) {
        //byId
        StockMainGroup current = findByIdSecured(id,null)
                .orElseThrow(() -> new NotFoundException("Stock main group not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);

       repository.save(current);
    }


    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
