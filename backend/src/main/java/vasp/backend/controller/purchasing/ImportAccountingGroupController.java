package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.importAccountingGroup.ImportAccountingGroupCreateDto;
import vasp.backend.dto.purchasing.importAccountingGroup.ImportAccountingGroupDto;
import vasp.backend.dto.purchasing.importAccountingGroup.ImportAccountingGroupUpdateDto;
import vasp.backend.entities.purchasing.ImportAccountingGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.ImportAccountingGroupService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/import-accounting-group")
public class ImportAccountingGroupController {

    private final ImportAccountingGroupService importAccountingGroupService;
    private final SearchSpecification<ImportAccountingGroup> filtersSpecification;
    private final Validator<ImportAccountingGroupCreateDto> createDtoValidator;

    public ImportAccountingGroupController(
            ImportAccountingGroupService importAccountingGroupService,
            SearchSpecification<ImportAccountingGroup> filtersSpecification, Validator<ImportAccountingGroupCreateDto> createDtoValidator
    ) {
        this.importAccountingGroupService = importAccountingGroupService;
        this.filtersSpecification = filtersSpecification;
        this.createDtoValidator = createDtoValidator;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<ImportAccountingGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(importAccountingGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<ImportAccountingGroupDto> getById(@PathVariable UUID id) {
        return importAccountingGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("ImportAccountingGroup not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<CardResponseDto> create(@Valid @RequestBody ImportAccountingGroupCreateDto createDto) {

        createDtoValidator.validate(createDto);
        
        return ResponseWrapper.success(importAccountingGroupService.save(createDto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody ImportAccountingGroupUpdateDto patch) {
        importAccountingGroupService.update(id, patch);
        return ResponseWrapper.success("ImportAccountingGroup updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = importAccountingGroupService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "ImportAccountingGroup deleted")
                : ResponseWrapper.error("ImportAccountingGroup not found");
    }
}
