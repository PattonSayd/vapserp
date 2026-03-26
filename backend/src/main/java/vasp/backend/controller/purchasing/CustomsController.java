package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.PatchSingleStringRequestDto;
import vasp.backend.dto.purchasing.customs.CustomsCreateDto;
import vasp.backend.dto.purchasing.customs.CustomsDto;
import vasp.backend.entities.importFiles.Customs;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.purchasing.CustomsService;

import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/customs")
public class CustomsController {

    private final CustomsService customsService;
    private final SearchSpecification<Customs> filtersSpecification;

    public CustomsController(
            CustomsService customsService,
            SearchSpecification<Customs> filtersSpecification
    ) {
        this.customsService = customsService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<CustomsDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(customsService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<CustomsDto> getById(@PathVariable UUID id) {
        return customsService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Custom not found: " + id));
    }

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody CustomsCreateDto createDto) {
        //save
        customsService.save(createDto);

        return ResponseWrapper.success("Customs created successfully");
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody PatchSingleStringRequestDto patch) {
        //update
        customsService.update(id, patch);

        return ResponseWrapper.success("Custom updated successfully");
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = customsService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Custom deleted")
                : ResponseWrapper.error("Custom not found");
    }
}
