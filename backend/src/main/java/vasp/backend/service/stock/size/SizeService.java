package vasp.backend.service.stock.size;


import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.size.SizeRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
@Transactional
public class SizeService extends BaseService<Size, SizeRepository> {

    private static final String businessOperation = ModuleItemEnum.SIZE_DEFINITION_CARD.name();

    public SizeService(SizeRepository repository,  PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    //region ------------------------------- Read ----------------------------------
    @Transactional(readOnly = true)
    public Page<SizeDto> getAll(Specification<Size> searchSpecification, Pageable pageable) {
        return  findAllSecuredPage(searchSpecification, pageable)
                .map(SizeDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<SizeDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(SizeDto::fromEntity);
    }
    //endregion
    // ------------------------------- Actions --------------------------------

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public SizeDto save(String name) {

        if(checkByName(name)){
            throw new AlreadyExistsException("Size with name '" + name + "' already exists.");
        }

        Size s = new Size();
        s.setName(name);

        var saved = saveWithCreatePrivilege(businessOperation, s);
        return SizeDto.fromEntity(saved);
    }

    /// Method to check Stock by name
    /// @return Boolean
    public boolean checkByName(String name) {
        return repository.existsByName(name);
    }

    @Transactional
    public void update(UUID id, String name) {
        // Find current entity
        Size current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Size not found: " + id));
        // exist by name
        if(checkByName(name)){
            throw new AlreadyExistsException("Size with name '" + name + "' already exists.");
        }
        //set name
        current.setName(name);
        saveWithCreatePrivilege(businessOperation, current);
    }
    // -----------------------------BUSINESS OPERATION --------------------------------
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}