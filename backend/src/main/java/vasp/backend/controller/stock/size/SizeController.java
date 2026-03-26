package vasp.backend.controller.stock.size;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.size.SizeDto;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.size.SizeService;
import vasp.backend.validator.stock.size.SizeValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/stock/size")
public class SizeController {

    private final SizeService sizeService;
    private final SizeValidator sizeValidator;
    private final SearchSpecification<Size> filtersSpecification;

    public SizeController(SizeService sizeService,
                          SizeValidator sizeValidator,
                          SearchSpecification<Size> filtersSpecification) {
        this.sizeService = sizeService;
        this.sizeValidator = sizeValidator;
        this.filtersSpecification = filtersSpecification;
    }

    /* ------------------------------- Read ----------------------------------*/

    @PostMapping("/list")
    public ResponseWrapper<Slice<SizeDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(sizeService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<SizeDto> getById(@PathVariable UUID id) {
        return sizeService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Size not found: " + id));
    }


    /* ------------------------------- Create ---------------------------------- */
    @PostMapping
    public ResponseWrapper<SizeDto> create(@Valid @RequestBody SingleStringRequestDTo incoming) {
        /// Validate
        sizeValidator.validate(incoming.name());
        /// Response
        return ResponseWrapper.success(sizeService.save(incoming.name()));
    }

    /* ------------------------------- Update ---------------------------------- */
    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody SingleStringRequestDTo incoming) {
        //update
        sizeService.update(id, incoming.name());
        //response
        return ResponseWrapper.success("Size updated successfully");
    }

    /* ------------------------------- DELETE ---------------------------------- */
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        //delete
        boolean deleted = sizeService.delete(id);
        //response
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Size not found: " + id);
    }

}
