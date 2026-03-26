package vasp.backend.controller.stock;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.brand.StockBrandDto;
import vasp.backend.entities.stock.StockBrand;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.StockBrandService;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/stock/brand")
public class StockBrandController {

    private final StockBrandService brandService;

    private final SearchSpecification<StockBrand> filtersSpecification;

    public StockBrandController(StockBrandService brandService,
                                SearchSpecification<StockBrand> filtersSpecification) {
        this.brandService = brandService;
        this.filtersSpecification = filtersSpecification;
    }

     /* ------------------------------- Create ---------------------------------- */

    @PostMapping("/list")
    public ResponseWrapper<Slice<StockBrandDto>> getAll(@RequestBody(required = false) PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();

        var spec = filtersSpecification.getSearchSpecification(request.getSearchRequestDto(), request.getGlobalOperator());

        Pageable pageable = request.toPageable(Set.of("name"), Sort.by(Sort.Order.asc("name").ignoreCase()));

        return ResponseWrapper.success(brandService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<StockBrandDto> getById(@PathVariable UUID id) {
        return brandService.findById(id).map(ResponseWrapper::success).orElseGet(() -> ResponseWrapper.error("Brand not found: " + id));
    }

    /*  ------------------------------- Create ---------------------------------- */

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody SingleStringRequestDTo request) {
        /// Validate
        brandService.save(request.name());
        /// Response
        return ResponseWrapper.success("Brand created successfully");
    }

    /* ------------------------------- Update ---------------------------------- */
    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @RequestBody SingleStringRequestDTo incoming) {
        //update
        brandService.update(id, incoming.name());
        //response
        return ResponseWrapper.success("Brand updated successfully");
    }

    /* ------------------------------- Delete ---------------------------------- */
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = brandService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Brand not found: " + id);
    }
}
