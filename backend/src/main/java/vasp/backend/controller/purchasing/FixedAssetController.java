package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.fixedAsset.FixedAssetCreateDto;
import vasp.backend.dto.purchasing.fixedAsset.FixedAssetDto;
import vasp.backend.dto.purchasing.fixedAsset.FixedAssetUpdateDto;
import vasp.backend.entities.purchasing.FixedAsset;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.FixedAssetService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/fixed-asset")
public class FixedAssetController {

    private final FixedAssetService fixedAssetService;
    private final SearchSpecification<FixedAsset> filtersSpecification;
    private final Validator<FixedAssetCreateDto> createDtoValidator;

    public FixedAssetController(
            FixedAssetService fixedAssetService,
            SearchSpecification<FixedAsset> filtersSpecification, Validator<FixedAssetCreateDto> createDtoValidator
    ) {
        this.fixedAssetService = fixedAssetService;
        this.filtersSpecification = filtersSpecification;
        this.createDtoValidator = createDtoValidator;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<FixedAssetDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(fixedAssetService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<FixedAssetDto> getById(@PathVariable UUID id) {
        return fixedAssetService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("FixedAsset not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<CardResponseDto> create(@Valid @RequestBody FixedAssetCreateDto createDto) {

        createDtoValidator.validate(createDto);
        
        return ResponseWrapper.success(fixedAssetService.save(createDto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody FixedAssetUpdateDto patch) {
        fixedAssetService.update(id, patch);
        return ResponseWrapper.success("FixedAsset updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = fixedAssetService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "FixedAsset deleted")
                : ResponseWrapper.error("FixedAsset not found");
    }
}
