package vasp.backend.controller.purchasing;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.purchasing.reason.ClosingReasonCreateDto;
import vasp.backend.dto.purchasing.reason.ClosingReasonUpdateDto;
import vasp.backend.dto.purchasing.reason.ClosingReasonResponseDto;
import vasp.backend.entities.purchasing.ClosingReason;
import vasp.backend.service.purchasing.ClosingReasonService;
import vasp.backend.service.SearchSpecification;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/purchasing/closing-reasons")
public class ClosingReasonController {
    private final ClosingReasonService closingReasonService;
    private final SearchSpecification<ClosingReason> filtersSpecification;

    public ClosingReasonController(ClosingReasonService closingReasonService, SearchSpecification<ClosingReason> filtersSpecification) {
        this.closingReasonService = closingReasonService;
        this.filtersSpecification = filtersSpecification;
    }

    /*  ------------------------------ CREATE ---------------------------------- */

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody ClosingReasonCreateDto dto) {
        //create
         closingReasonService.create(dto);

        return ResponseWrapper.success("Closing reason created successfully");
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid @RequestBody ClosingReasonUpdateDto dto) {

        closingReasonService.update(id, dto);

        return ResponseWrapper.success("Closing reason updated successfully");
    }

    /*  ------------------------------ READ ---------------------------------- */

    @GetMapping("/{id}")
    public ResponseWrapper<ClosingReasonResponseDto> getById(@PathVariable UUID id) {
        return ResponseWrapper.success(closingReasonService.getById(id));
    }

    @PostMapping("/list")
    public ResponseWrapper<Slice<ClosingReasonResponseDto>> getAll(@RequestBody PaginationAndFilter request) {

        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );

        //Paginate data
        var allowedSortProps = Set.of("name"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(closingReasonService.getAll(spec,pageable));
    }


    /* ------------------------------- DELETE ---------------------------------- */
    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        closingReasonService.delete(id);
        return ResponseWrapper.success("Closing reason deleted successfully");
    }
}

