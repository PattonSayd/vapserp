package vasp.backend.controller.batch;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.batch.BatchCreateDto;
import vasp.backend.dto.stock.batch.BatchReadDto;
import vasp.backend.dto.stock.batch.BatchUpdateDto;
import vasp.backend.entities.batch.Batch;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.batch.BatchService;

import java.util.UUID;

@RestController
@RequestMapping("/api/batch")
public class BatchController {

    private final BatchService batchService;
    private final SearchSpecification<Batch> filtersSpecification;

    /* ------------------------------- Constructor -------------------------------- */

    public BatchController(BatchService batchService, SearchSpecification<Batch> filtersSpecification) {
        this.batchService = batchService;
        this.filtersSpecification = filtersSpecification;
    }

    /* ------------------------------- Read -------------------------------- */

    @PostMapping("/list")
    public ResponseWrapper<Slice<BatchReadDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("code").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(batchService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<BatchReadDto> getById(@PathVariable UUID id) {
        return batchService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Batch not found: " + id));
    }

    /* ------------------------------- Create -------------------------------- */

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody BatchCreateDto batchCreateDto) {

        batchService.save(batchCreateDto);

        return ResponseWrapper.success("created successfully");
    }

    /* ------------------------------- Delete -------------------------------- */

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = batchService.delete(id);
        return deleted ? ResponseWrapper.success("Deleted", "Batch deleted")
                : ResponseWrapper.error("Not found");
    }

    /* ------------------------------- Update -------------------------------- */


    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(
            @PathVariable UUID id,
            @Valid
            @RequestBody BatchUpdateDto patch) {
        //update
        batchService.update(id, patch);

        return ResponseWrapper.success("Batch updated successfully");
    }
}
