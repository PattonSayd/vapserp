package vasp.backend.controller.stock.color;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.color.ColorGroupDetailCreateDto;
import vasp.backend.dto.stock.color.ColorGroupDetailDto;
import vasp.backend.entities.stock.color.ColorGroupDetail;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.color.ColorGroupDetailService;

import java.util.UUID;

@RestController
@RequestMapping("/api/color-group-details")
public class ColorGroupDetailController {

    private final ColorGroupDetailService colorGroupDetailServiceService;
    private final SearchSpecification<ColorGroupDetail> filtersSpecification;

    public ColorGroupDetailController(ColorGroupDetailService colorGroupDetailServiceService,
                                      SearchSpecification<ColorGroupDetail> filtersSpecification) {
        this.colorGroupDetailServiceService = colorGroupDetailServiceService;
        this.filtersSpecification = filtersSpecification;
    }
    /* ------------------------------- Read ---------------------------------- */

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.COLOR_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Slice<ColorGroupDetailDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("createdAt").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(colorGroupDetailServiceService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.COLOR_GROUP_DEFINITION_CARD)
    public ResponseWrapper<ColorGroupDetailDto> getById(@PathVariable UUID id) {
        return colorGroupDetailServiceService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Color Group not found: " + id));
    }

    @GetMapping("/getByColorGroupId/{id}")
    @BusinessOperation(ModuleItemEnum.COLOR_GROUP_DEFINITION_CARD)
    public ResponseWrapper<ColorGroupDetailDto> getByColorGroupId(@PathVariable UUID id) {
       return ResponseWrapper.success(colorGroupDetailServiceService.findByColorGroupId(id));
    }


    /*  ------------------------------- Create ----------------------------------*/

    @PostMapping
    public ResponseWrapper<ColorGroupDetailDto> create(@Valid @RequestBody ColorGroupDetailCreateDto createDto) {
        /// Response
        return ResponseWrapper.success(colorGroupDetailServiceService.save(createDto));
    }

    /* ------------------------------- UPDATE ---------------------------------- */

    @PutMapping("/{id}")
    public ResponseWrapper<ColorGroupDetailDto> update(@PathVariable UUID id, @RequestBody ColorGroupDetailCreateDto incoming) {
        return ResponseWrapper.success(colorGroupDetailServiceService.update(id, incoming));
    }

    /*  ------------------------------- DELETE ---------------------------------- */
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = colorGroupDetailServiceService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Stock not found: " + id);
    }
}
