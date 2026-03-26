package vasp.backend.controller;


import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.MovementGroupDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.entities.movement.MovementGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.movement.MovementGroupService;
import vasp.backend.service.SearchSpecification;

import java.util.UUID;

@RestController
@RequestMapping("/api/movement-group")
public class MovementGroupController {

    private final MovementGroupService movementGroupService;
    private final SearchSpecification<MovementGroup> filtersSpecification;

    public MovementGroupController(MovementGroupService projectService, SearchSpecification<MovementGroup> filtersSpecification) {
        this.movementGroupService = projectService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<MovementGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(movementGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<MovementGroupDto> getById(@PathVariable UUID id) {
        return movementGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Movement Group not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<Void> create(@Valid @RequestBody SingleStringRequestDTo dto) {
        // Save Movement Group
        movementGroupService.save(dto);
        // Return response
        return ResponseWrapper.success();
    }

    /**     * Update Movement Group by id
     * @param id
     * @param  dto
     * @return ResponseWrapper<String>
     */
    @PatchMapping(path = "/{id}", consumes = "application/json-patch+json")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody SingleStringRequestDTo dto) {
        // Update Movement Group
        movementGroupService.update(id,dto);
        // Return     response
        return ResponseWrapper.success( "Movement Group updated");
    }


    /**     * Delete Movement Group by id
     * @param id
     * @return ResponseWrapper<String>
     */
    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {

        boolean deleted = movementGroupService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Movement Group deleted")
                : ResponseWrapper.error("Movement Group not found");
    }
}
