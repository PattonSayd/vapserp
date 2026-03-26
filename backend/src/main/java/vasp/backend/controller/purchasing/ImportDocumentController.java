package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.importDocument.ImportDocumentCreateDto;
import vasp.backend.dto.purchasing.importDocument.ImportDocumentDto;
import vasp.backend.dto.purchasing.importDocument.ImportDocumentUpdateDto;
import vasp.backend.entities.purchasing.ImportDocument;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.ImportDocumentService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/import-document")
public class ImportDocumentController {

    private final ImportDocumentService importDocumentService;
    private final SearchSpecification<ImportDocument> filtersSpecification;
    private final Validator<ImportDocumentCreateDto> createDtoValidator;

    public ImportDocumentController(
            ImportDocumentService importDocumentService,
            SearchSpecification<ImportDocument> filtersSpecification, Validator<ImportDocumentCreateDto> createDtoValidator
    ) {
        this.importDocumentService = importDocumentService;
        this.filtersSpecification = filtersSpecification;
        this.createDtoValidator = createDtoValidator;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<ImportDocumentDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(importDocumentService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<ImportDocumentDto> getById(@PathVariable UUID id) {
        return importDocumentService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("ImportDocument not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<CardResponseDto> create(@Valid @RequestBody ImportDocumentCreateDto createDto) {

        createDtoValidator.validate(createDto);
        
        return ResponseWrapper.success(importDocumentService.save(createDto));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody ImportDocumentUpdateDto patch) {
        importDocumentService.update(id, patch);
        return ResponseWrapper.success("ImportDocument updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = importDocumentService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "ImportDocument deleted")
                : ResponseWrapper.error("ImportDocument not found");
    }
}
