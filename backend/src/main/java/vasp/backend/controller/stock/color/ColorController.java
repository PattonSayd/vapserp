package vasp.backend.controller.stock.color;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.color.ColorCreateDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.color.ColorService;
import vasp.backend.validator.stock.color.ColorValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/color")
public class ColorController {

    private final ColorService colorService;
    private final ColorValidator colorValidator;
    private final SearchSpecification<Color> filtersSpecification;

    public ColorController(ColorService colorService,
                                            ColorValidator colorValidator,
                                            SearchSpecification<Color> filtersSpecification) {
        this.colorService = colorService;
        this.colorValidator = colorValidator;
        this.filtersSpecification = filtersSpecification;
    }

    /* ------------------------------- Read ---------------------------------- */

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<Slice<ColorDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(colorService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<ColorDto> getById(@PathVariable UUID id) {
        return colorService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Color not found: " + id));
    }

    //endregion

    //region ------------------------------- Create ----------------------------------
    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody ColorCreateDto dto) {
        /// Validate
        colorValidator.validate(dto);
        //create
        colorService.save(dto);
        /// Response
        return ResponseWrapper.success("Color created successfully");
    }
    //endregion

    //region ------------------------------- Update ----------------------------------
    @PatchMapping("/{id}")
    public ResponseWrapper<ColorDto> update(@PathVariable UUID id, @RequestBody ColorCreateDto incoming) {
        return ResponseWrapper.success(colorService.update(id, incoming));
    }

    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = colorService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Color not found: " + id);
    }

    //endregion
}
