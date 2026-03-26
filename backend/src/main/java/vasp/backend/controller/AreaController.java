package vasp.backend.controller;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.area.AreaCreateDto;
import vasp.backend.dto.area.AreaDto;
import vasp.backend.dto.area.AreaUpdateDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.entities.area.Area;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.customer.AreaService;
import vasp.backend.service.SearchSpecification;

import java.util.UUID;

@RestController
@RequestMapping("/api/area")
public class AreaController {

    private final AreaService areaService;
    private final SearchSpecification<Area> filtersSpecification;

    public AreaController(AreaService areaService, SearchSpecification<Area> filtersSpecification) {
        this.areaService = areaService;
        this.filtersSpecification = filtersSpecification;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<Slice<AreaDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(areaService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<AreaDto> getById(@PathVariable UUID id) {
        return areaService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("SubGroup not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<AreaDto> create(@Valid @RequestBody AreaCreateDto areaCreateDto) {
        AreaDto savedDto = areaService.save(areaCreateDto);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody AreaUpdateDto patch) {
        areaService.update(id, patch);
        return ResponseWrapper.success("Area updated successfully");
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.AREA_DEFINITION_CARD)
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = areaService.deleteArea(id);
        return deleted ? ResponseWrapper.success("Deleted", "Area deleted")
                : ResponseWrapper.error("Area not found");
    }
}
