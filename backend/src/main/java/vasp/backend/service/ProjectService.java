package vasp.backend.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.project.ProjectDto;
import vasp.backend.entities.Project;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.repositories.ProjectRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.time.Duration;
import java.util.Optional;
import java.util.UUID;

@Service
public class ProjectService extends BaseService<Project, ProjectRepository> {

    private static final String businessOperation = ModuleItemEnum.PROJECT_DEFINITION_CARD.name();

    public ProjectService(ProjectRepository repository, PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    /*-------------------------------Read ------------------------------------------------*/

    /**
     * Retrieves a paginated list of ProjectDto, applying security filters.
     *
     * @param searchSpecification Specification for filtering Project entities
     * @param pageable            Pageable object for pagination information
     * @return Page of ProjectDto
     */
    @Transactional(readOnly = true)
    public Page<ProjectDto> getAll(Specification<Project> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification,pageable).map(project -> {

            long durationMillis = project.getEstimatedDuration();
            //from millisecond to Duration
            Duration duration = Duration.ofMillis(durationMillis);
            //Get days
            long days = duration.toDays();
            //Get hours
            long hours = duration.toHoursPart();
            //Get minutes
            long minutes = duration.toMinutesPart();
            //return
            return ProjectDto.fromEntity(project,days,hours,minutes);
        });
    }


    /**
     * Retrieves a ProjectDto by its ID, applying security filters.
     *
     * @param id UUID of the Project to retrieve
     * @return Optional containing the ProjectDto if found and accessible, otherwise empty
     */
    public Optional<ProjectDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id,null).map(project -> {
            long durationMillis = project.getEstimatedDuration();
            Duration duration = Duration.ofMillis(durationMillis);
            //Get days
            long days = duration.toDays();
            //Get hours
            long hours = duration.toHoursPart();
            //Get minutes
            long minutes = duration.toMinutesPart();
            // result
            return ProjectDto.fromEntity(project,days,hours,minutes);
        });
    }

    /*---------------------------Action------------------------------------------------------ */


    /**
     * Create and save a new Project entity based on the provided SingleStringRequestDTo.
     *
     * @param singleStringRequestDTo DTO containing the name of the new Project
     * @return ProjectDto representing the saved Project entity
     * @throws AlreadyExistsException if a Project with the same name already exists
     */
    @Transactional
    public ProjectDto save(SingleStringRequestDTo singleStringRequestDTo){

        if(repository.existsByName(singleStringRequestDTo.name())){
            throw new AlreadyExistsException("Project with name " + singleStringRequestDTo.name() + " already exists");
        }

        Project project = new Project();
        project.setName(singleStringRequestDTo.name());

        var entity = repository.save(project);

        return ProjectDto.fromEntity(entity,0L,0L,0L);
    }

    /**
     * Delete a Project by its ID
     *
     * @param id UUID of the Project to delete
     * @return true if deletion was successful, false otherwise
     */
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }


    @Override
   protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
