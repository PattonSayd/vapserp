package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.fixedAssetsMainGroup.FixedAssetsMainGroupCreateDto;
import vasp.backend.dto.purchasing.fixedAssetsMainGroup.FixedAssetsMainGroupDto;
import vasp.backend.dto.purchasing.fixedAssetsMainGroup.FixedAssetsMainGroupUpdateDto;
import vasp.backend.entities.purchasing.FixedAssetsMainGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.FixedAssetsMainGroupService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/fixed-assets-main-group")
public class FixedAssetsMainGroupController {

    private final FixedAssetsMainGroupService fixedAssetsMainGroupService;
    private final SearchSpecification<FixedAssetsMainGroup> filtersSpecification;
    private final Validator<FixedAssetsMainGroupCreateDto> createDtoValidator;

    public FixedAssetsMainGroupController(
            FixedAssetsMainGroupService fixedAssetsMainGroupService,
            SearchSpecification<FixedAssetsMainGroup> filtersSpecification, Validator<FixedAssetsMainGroupCreateDto> createDtoValidator
    ) {
        this.fixedAssetsMainGroupService = fixedAssetsMainGroupService;
        this.filtersSpecification = filtersSpecification;
        this.createDtoValidator = createDtoValidator;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<FixedAssetsMainGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(fixedAssetsMainGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<FixedAssetsMainGroupDto> getById(@PathVariable UUID id) {
        return fixedAssetsMainGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("FixedAssetsMainGroup not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<CardResponseDto> create(@Valid @RequestBody FixedAssetsMainGroupCreateDto createDto) {

        createDtoValidator.validate(createDto);
        
        return ResponseWrapper.success(fixedAssetsMainGroupService.save(createDto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody FixedAssetsMainGroupUpdateDto patch) {
        fixedAssetsMainGroupService.update(id, patch);
        return ResponseWrapper.success("FixedAssetsMainGroup updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = fixedAssetsMainGroupService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "FixedAssetsMainGroup deleted")
                : ResponseWrapper.error("FixedAssetsMainGroup not found");
    }
}
