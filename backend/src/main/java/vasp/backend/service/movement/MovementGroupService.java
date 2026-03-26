package vasp.backend.service.movement;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.MovementGroupDto;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.entities.movement.MovementGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.MovementGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class MovementGroupService extends BaseService<MovementGroup, MovementGroupRepository> {

    private static final String businessOperation = ModuleItemEnum.MOVEMENT_GROUP_CARD.name();

    public MovementGroupService(MovementGroupRepository repository,
                                PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    /*-------------------------------Read ----------------------------------------------------*/

    /**     * Get all Movement Groups with pagination and filtering
     * @param searchSpecification
     * @param pageable
     * @return
     */
    @Transactional(readOnly = true)
    public Page<MovementGroupDto> getAll(Specification<MovementGroup> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification,pageable).map(MovementGroupDto::fromEntity);
    }

    /**     * Find Movement Group by id
     * @param id
     * @return
     */
    public Optional<MovementGroupDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id,null).map(MovementGroupDto::fromEntity);
    }

    /*---------------------------Action------------------------------------------------------ */


    /**     * Save new Movement Group
     * @param singleStringRequestDTo
     */
    @Transactional
    public void save(SingleStringRequestDTo singleStringRequestDTo){
        //check if name exists
        if(repository.existsByName(singleStringRequestDTo.name())){
            throw new AlreadyExistsException("Movement Group with name " + singleStringRequestDTo.name() + " already exists");
        }

        //create new
        MovementGroup movementGroup = new MovementGroup();
        movementGroup.setName(singleStringRequestDTo.name());
        //save
        repository.save(movementGroup);
    }

    /**     * Update Movement Group
     * @param id
     * @param singleStringRequestDTo
     */
    @Transactional
    public void update(UUID id,SingleStringRequestDTo singleStringRequestDTo){

        MovementGroup movementGroup =  repository.findById(id).orElseThrow(()-> new NotFoundException("Movement Group with id " + id + " not found"));

        if(repository.existsByName(singleStringRequestDTo.name())){
            throw new AlreadyExistsException("Movement Group with name " + singleStringRequestDTo.name() + " already exists");
        }

        movementGroup.setName(singleStringRequestDTo.name());
        //save
        repository.save(movementGroup);
    }


    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /* ----------------------- Business Operation -------------------------------------------- */

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}

