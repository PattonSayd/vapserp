package vasp.backend.controller;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.project.ProjectDto;
import vasp.backend.entities.Project;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.ProjectService;
import vasp.backend.service.SearchSpecification;

import java.util.UUID;

@RestController
@RequestMapping("/api/project")
public class ProjectController {

    private final ProjectService projectService;
    private final SearchSpecification<Project> filtersSpecification;

    public ProjectController(ProjectService projectService, SearchSpecification<Project> filtersSpecification) {
        this.projectService = projectService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<Slice<ProjectDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(projectService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<ProjectDto> getById(@PathVariable UUID id) {
        return projectService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Project not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<ProjectDto> create(@Valid @RequestBody SingleStringRequestDTo dto) {
        ProjectDto savedDto = projectService.save(dto);
        return ResponseWrapper.success(savedDto);
    }


    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = projectService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Project deleted")
                : ResponseWrapper.error("Area not found");
    }
}
