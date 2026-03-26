package vasp.backend.controller.stock.unit;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.unit.UnitCreateDto;
import vasp.backend.dto.stock.unit.UnitDto;
import vasp.backend.dto.stock.unit.UnitUpdateDto;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.UnitService;
import vasp.backend.validator.stock.unit.UnitValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/unit")
public class UnitController {

    private final UnitService unitService;
    private final SearchSpecification<Unit> filtersSpecification;
    private final UnitValidator unitValidator;

    public UnitController(UnitService colorService, SearchSpecification<Unit> filtersSpecification, UnitValidator unitValidator) {
        this.unitService = colorService;
        this.filtersSpecification = filtersSpecification;
        this.unitValidator = unitValidator;
    }

    //region ------------------------------- Read ----------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<Slice<UnitDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(unitService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<UnitDto> getById(@PathVariable UUID id) {
        return unitService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Unit not found: " + id));
    }

    //endregion

    //region ------------------------------- Create ----------------------------------
    @PostMapping
    public ResponseWrapper<String> create(@Valid  @RequestBody UnitCreateDto dto) {
        // Validate
        unitValidator.validate(dto);
        // save
        unitService.save(dto);
        // Response
        return ResponseWrapper.success("Unit created successfully");
    }

    //endregion

    //region ------------------------------- Update ----------------------------------
    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody UnitUpdateDto patch) {
        // update
        unitService.update(id, patch);
        // Response
        return ResponseWrapper.success("Unit updated successfully");
    }

    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = unitService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Unit not found: " + id);
    }

    //endregion
}
