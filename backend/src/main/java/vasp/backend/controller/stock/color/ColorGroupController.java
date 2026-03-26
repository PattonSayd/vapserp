package vasp.backend.controller.stock.color;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.color.ColorGroupDto;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.color.ColorGroupService;

import java.util.UUID;

@RestController
@RequestMapping("/api/color-group")
public class ColorGroupController {

    private final ColorGroupService colorGroupService;
    private final SearchSpecification<ColorGroup> filtersSpecification;

    public ColorGroupController(ColorGroupService colorGroupService,
                                SearchSpecification<ColorGroup> filtersSpecification) {
        this.colorGroupService = colorGroupService;
        this.filtersSpecification = filtersSpecification;
    }

    //region ------------------------------- Read ----------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<Slice<ColorGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(colorGroupService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<ColorGroupDto> getById(@PathVariable UUID id) {
        return colorGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Color Group not found: " + id));
    }

    //endregion

    //region ------------------------------- Create ----------------------------------

    @PostMapping
    public ResponseWrapper<ColorGroupDto> create(@Valid @RequestBody SingleStringRequestDTo incoming) {
        /// Response
        return ResponseWrapper.success(colorGroupService.save(incoming.name()));
    }
    //endregion

    //region ------------------------------- Update ----------------------------------
    @PutMapping("/{id}")
    public ResponseWrapper<ColorGroupDto> update(@PathVariable UUID id, @RequestBody SingleStringRequestDTo incoming) {
        return ResponseWrapper.success(colorGroupService.update(id, incoming));
    }

    //endregion

    //region ------------------------------- DELETE ----------------------------------


    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = colorGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Color Group not found: " + id);
    }

    //endregion
}
