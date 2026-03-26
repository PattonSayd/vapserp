package vasp.backend.controller.stock;


import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.manufacturer.ManufacturerDto;
import vasp.backend.entities.stock.Manufacturer;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.ManufacturerService;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/stock/manufacturer")

public class ManufacturerController {

    private final ManufacturerService manufacturerService;
    private final SearchSpecification<Manufacturer> filtersSpecification;

    public ManufacturerController(ManufacturerService manufacturerService,
                                  SearchSpecification<Manufacturer> filtersSpecification) {
        this.manufacturerService = manufacturerService;
        this.filtersSpecification = filtersSpecification;
    }

    //------------------------------- READ ----------------------------------

    @PostMapping("/list")
    public ResponseWrapper<Slice<ManufacturerDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("name", "createdAt", "updatedAt"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(manufacturerService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<ManufacturerDto> getById(@PathVariable UUID id) {
        return manufacturerService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Manufacturer not found: " + id));
    }

    // ------------------------------- Create ----------------------------------

    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody SingleStringRequestDTo dto) {
        //save
        manufacturerService.save(dto);
        // Response
        return ResponseWrapper.success();
    }

    // ------------------------------- Create ----------------------------------

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,
                                                   @RequestBody SingleStringRequestDTo incoming) {
        // update
        manufacturerService.update(id, incoming);
        //response
        return ResponseWrapper.success("Manufacturer updated successfully");
    }

    // ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = manufacturerService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Manufacturer not found: " + id);
    }
}
