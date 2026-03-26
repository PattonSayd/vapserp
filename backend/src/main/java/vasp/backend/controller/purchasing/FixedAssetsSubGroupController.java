package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.fixedAssetsSubGroup.FixedAssetsSubGroupCreateDto;
import vasp.backend.dto.purchasing.fixedAssetsSubGroup.FixedAssetsSubGroupDto;
import vasp.backend.dto.purchasing.fixedAssetsSubGroup.FixedAssetsSubGroupUpdateDto;
import vasp.backend.entities.purchasing.FixedAssetsSubGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.FixedAssetsSubGroupService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/fixed-assets-sub-group")
public class FixedAssetsSubGroupController {

    private final FixedAssetsSubGroupService fixedAssetsSubGroupService;
    private final SearchSpecification<FixedAssetsSubGroup> filtersSpecification;
    private final Validator<FixedAssetsSubGroupCreateDto> createDtoValidator;

    public FixedAssetsSubGroupController(
            FixedAssetsSubGroupService fixedAssetsSubGroupService,
            SearchSpecification<FixedAssetsSubGroup> filtersSpecification, Validator<FixedAssetsSubGroupCreateDto> createDtoValidator
    ) {
        this.fixedAssetsSubGroupService = fixedAssetsSubGroupService;
        this.filtersSpecification = filtersSpecification;
        this.createDtoValidator = createDtoValidator;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<FixedAssetsSubGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(fixedAssetsSubGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<FixedAssetsSubGroupDto> getById(@PathVariable UUID id) {
        return fixedAssetsSubGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("FixedAssetsSubGroup not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<CardResponseDto> create(@Valid @RequestBody FixedAssetsSubGroupCreateDto createDto) {

        createDtoValidator.validate(createDto);
        
        return ResponseWrapper.success(fixedAssetsSubGroupService.save(createDto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody FixedAssetsSubGroupUpdateDto patch) {
        fixedAssetsSubGroupService.update(id, patch);
        return ResponseWrapper.success("FixedAssetsSubGroup updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = fixedAssetsSubGroupService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "FixedAssetsSubGroup deleted")
                : ResponseWrapper.error("FixedAssetsSubGroup not found");
    }
}
