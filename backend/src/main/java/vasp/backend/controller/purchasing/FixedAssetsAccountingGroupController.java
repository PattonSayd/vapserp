package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.fixedAssetsAccountingGroup.FixedAssetsAccountingGroupCreateDto;
import vasp.backend.dto.purchasing.fixedAssetsAccountingGroup.FixedAssetsAccountingGroupDto;
import vasp.backend.dto.purchasing.fixedAssetsAccountingGroup.FixedAssetsAccountingGroupUpdateDto;
import vasp.backend.entities.purchasing.FixedAssetsAccountingGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.FixedAssetsAccountingGroupService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/fixed-assets-accounting-group")
public class FixedAssetsAccountingGroupController {

    private final FixedAssetsAccountingGroupService fixedAssetsAccountingGroupService;
    private final SearchSpecification<FixedAssetsAccountingGroup> filtersSpecification;
    private final Validator<FixedAssetsAccountingGroupCreateDto> createDtoValidator;

    public FixedAssetsAccountingGroupController(
            FixedAssetsAccountingGroupService fixedAssetsAccountingGroupService,
            SearchSpecification<FixedAssetsAccountingGroup> filtersSpecification, Validator<FixedAssetsAccountingGroupCreateDto> createDtoValidator
    ) {
        this.fixedAssetsAccountingGroupService = fixedAssetsAccountingGroupService;
        this.filtersSpecification = filtersSpecification;
        this.createDtoValidator = createDtoValidator;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<FixedAssetsAccountingGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(fixedAssetsAccountingGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<FixedAssetsAccountingGroupDto> getById(@PathVariable UUID id) {
        return fixedAssetsAccountingGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("FixedAssetsAccountingGroup not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<CardResponseDto> create(@Valid @RequestBody FixedAssetsAccountingGroupCreateDto createDto) {

        createDtoValidator.validate(createDto);
        
        return ResponseWrapper.success(fixedAssetsAccountingGroupService.save(createDto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody FixedAssetsAccountingGroupUpdateDto patch) {
        fixedAssetsAccountingGroupService.update(id, patch);
        return ResponseWrapper.success("FixedAssetsAccountingGroup updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = fixedAssetsAccountingGroupService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "FixedAssetsAccountingGroup deleted")
                : ResponseWrapper.error("FixedAssetsAccountingGroup not found");
    }
}
