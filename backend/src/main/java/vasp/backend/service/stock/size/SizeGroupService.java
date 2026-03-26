package vasp.backend.service.stock.size;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.size.SizeGroupDto;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.size.SizeGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
@Transactional
public class SizeGroupService extends BaseService<SizeGroup, SizeGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.SIZE_GROUP_CARD.name();

    public SizeGroupService(SizeGroupRepository repository,
                                               PrivilegeService privilegeService,
                                               UserService userService) {
        super(repository, privilegeService, userService);
    }

    /* ------------------------------- Read ---------------------------------- */
    @Transactional(readOnly = true)
    public Page<SizeGroupDto> getAll(Specification<SizeGroup> searchSpecification, Pageable pageable) {
        return  findAllSecuredPage(searchSpecification, pageable)
                .map(SizeGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<SizeGroupDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(SizeGroupDto::fromEntity);
    }

    /* ------------------------------- Actions -------------------------------- */

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public void save(String name) {
        //check name
        if(checkByName(name)){
            throw new AlreadyExistsException("Size group already exists: " + name);
        }
        //create    entity
        SizeGroup s = new SizeGroup();
        s.setName(name);
        //save
        saveWithCreatePrivilege(businessOperation, s);
    }

    /// Method to check Stock by name
    /// @return Boolean
    public boolean checkByName(String name) {
        return repository.existsByName(name);
    }

    @Transactional
    public void update(UUID id, String name) {
        //check name
        if(checkByName(name)){
            throw new AlreadyExistsException("Size group already exists: " + name);
        }
        // Find current entity
        SizeGroup current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Size group not found: " + id));

        current.setName(name);
        //save
        repository.save(current);
    }
    /* -----------------------------BUSINESS OPERATION -------------------------------- */
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}