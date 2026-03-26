package vasp.backend.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.ResponsibilityCenterDto;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.repositories.ResponsibilityCenterRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class ResponsibilityCenterService extends BaseService<ResponsibilityCenter, ResponsibilityCenterRepository> {

    private static final String businessOperation = ModuleItemEnum.RESPONSIBILITY_CENTER_DEFINITION_CARD.name();
    private final ResponsibilityCenterRepository repository;

    public ResponsibilityCenterService(
            ResponsibilityCenterRepository repository,
            PrivilegeService privilegeService,
            UserService userService) {
        super(repository, privilegeService, userService);
        this.repository = repository;
    }

    /**
     * Retrieve a paginated list of Responsibility Centers with security checks and convert to DTOs
     *
     * @param searchSpecification Specification for filtering Responsibility Centers
     * @param pageable            Pageable object for pagination and sorting
     * @return Page of ResponsibilityCenterDto
     */
    @Transactional(readOnly = true)
    public Page<ResponsibilityCenterDto> getAll(Specification<ResponsibilityCenter> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(ResponsibilityCenterDto::fromEntity);
    }


    /**
     * Save a new Responsibility Center after checking for duplicates
     *
     * @param name Name of the Responsibility Center
     * @return Saved ResponsibilityCenterDto
     * @throws AlreadyExistsException if a Responsibility Center with the same name already exists
     */
    @Transactional
    public ResponsibilityCenterDto save(String name) {

        if(repository.existsByName(name)){
            throw new AlreadyExistsException("Responsibility Center with the same name already exists.");
        }

        ResponsibilityCenter rs = new ResponsibilityCenter();
        rs.setName(name);

        var saved = saveWithCreatePrivilege(businessOperation, rs);
        return ResponsibilityCenterDto.fromEntity(saved);
    }

    /**
     * Find a Responsibility Center by its ID and convert to DTO
     *
     * @param id UUID of the Responsibility Center
     * @return Optional containing ResponsibilityCenterDto if found, empty otherwise
     */
    @Transactional(readOnly = true)
    public Optional<ResponsibilityCenterDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(ResponsibilityCenterDto::fromEntity);
    }

    /**
     * Delete a Responsibility Center by its ID
     *
     * @return true if deletion was successful, false otherwise
     */
    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    /**
     * Check if a Responsibility Center exists by its ID
     *
     * @param uuid UUID of the Responsibility Center
     * @return true if it exists, false otherwise
     */
    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
