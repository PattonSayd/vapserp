package vasp.backend.controller.stock.size;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.size.SizeGroupDetailCreateDto;
import vasp.backend.dto.stock.size.SizeGroupDetailDto;
import vasp.backend.entities.stock.size.SizeGroupDetail;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.size.SizeGroupDetailService;
import vasp.backend.validator.stock.size.SizeGroupDetailValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/stock/size-group-detail")
public class SizeGroupDetailController {

    private final SizeGroupDetailService sizeGroupDetailService;
    private final SearchSpecification<SizeGroupDetail> filtersSpecification;

    public SizeGroupDetailController(SizeGroupDetailService sizeGroupDetailService,
                                     SizeGroupDetailValidator sizeGroupDetailValidator,
                                     SearchSpecification<SizeGroupDetail> filtersSpecification) {
        this.sizeGroupDetailService = sizeGroupDetailService;
        this.filtersSpecification = filtersSpecification;
    }

    //region ------------------------------- Read ----------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.SIZE_GROUP_CARD)
    public ResponseWrapper<Slice<SizeGroupDetailDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Pageable defining
        Pageable pageable = request.toPageable(null, null);

        return ResponseWrapper.success(sizeGroupDetailService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.SIZE_GROUP_CARD)
    public ResponseWrapper<SizeGroupDetailDto> getById(@PathVariable UUID id) {
        return sizeGroupDetailService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Size Group detail not found: " + id));
    }


    @GetMapping("/getBySizeGroupId/{id}")
    @BusinessOperation(ModuleItemEnum.COLOR_GROUP_DEFINITION_CARD)
    public ResponseWrapper<SizeGroupDetailDto> getBySizeGroupId(@PathVariable UUID id) {
        return ResponseWrapper.success(sizeGroupDetailService.findBySizeGroupId(id));
    }
    //endregion

    //region ------------------------------- Create ----------------------------------
    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody SizeGroupDetailCreateDto createDto) {

        /// Response
        sizeGroupDetailService.save(createDto);
        return ResponseWrapper.success("Created Successfully");
    }
    //endregion

    //region ------------------------------- Update ----------------------------------
    @PutMapping("/{id}")
    public ResponseWrapper<SizeGroupDetailDto> update(@PathVariable UUID id, @RequestBody SizeGroupDetailCreateDto updateDto) {
        return ResponseWrapper.success(sizeGroupDetailService.update(id, updateDto));
    }
    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = sizeGroupDetailService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Size Group Detail not found: " + id);
    }
    //endregion
}
