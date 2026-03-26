package vasp.backend.service.stock;

import com.github.fge.jsonpatch.JsonPatch;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.shelf.ShelfCreateDto;
import vasp.backend.dto.stock.shelf.ShelfDto;
import vasp.backend.entities.stock.Shelf;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.ShelfRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

import static vasp.backend.util.JsonPatchUtil.applyAndValidate;


@Service
public class ShelfService extends BaseService<Shelf, ShelfRepository> {

    private static final String businessOperation = ModuleItemEnum.SHELF_DEFINITION_CARD.name();

    public ShelfService(ShelfRepository repository, PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

//-------------------------------Read ------------------------------------------------


    @Transactional(readOnly = true)
    public Page<ShelfDto> getAll(Specification<Shelf> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(ShelfDto::fromEntity);
    }

    /// Retrieves a StockMainGroupDto by its ID, applying security filters.
    ///
    /// @param id UUID of the StockMainGroup to retrieve
    ///
    /// @return Optional containing the StockMainGroupDto if found and accessible, otherwise empty
    @Transactional(readOnly = true)
    public Optional<ShelfDto> findById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(ShelfDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public ShelfDto save(ShelfCreateDto incoming) {

        if(repository.existsByName(incoming.name())){
            throw new AlreadyExistsException("Shelf with name '" + incoming.name() + "' already exists.");
        }

        Shelf shelf = new Shelf();
        shelf.setName(incoming.name());
        shelf.setDescription(incoming.description());

        var saved = saveWithCreatePrivilege(businessOperation, shelf);
        return ShelfDto.fromEntity(saved);
    }

    @Transactional
    public ShelfDto update(UUID id, JsonPatch patch) {
        Shelf shelf = repository.findById(id).orElseThrow(() -> new NotFoundException("Shelf not found: " + id));
        //Apply patch
        ShelfDto patched = applyAndValidate(patch, ShelfDto.fromEntity(shelf), ShelfDto.class);
        //From Dto to entity
        Shelf shelfEntity = ShelfDto.toEntity(patched);

        repository.save(shelfEntity);
        return ShelfDto.fromEntity(shelfEntity);
    }


    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
