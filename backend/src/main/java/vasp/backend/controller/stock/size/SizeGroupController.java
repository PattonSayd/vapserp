package vasp.backend.controller.stock.size;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Size;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.size.SizeGroupDto;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.size.SizeGroupService;
import vasp.backend.validator.stock.size.SizeGroupValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/stock/size-group")
public class SizeGroupController {

    private final SizeGroupService sizeGroupService;
    private final SizeGroupValidator sizeValidator;
    private final SearchSpecification<SizeGroup> filtersSpecification;

    public SizeGroupController(SizeGroupService sizeGroupService,
                               SizeGroupValidator validator,
                               SearchSpecification<SizeGroup> filtersSpecification) {
        this.sizeGroupService = sizeGroupService;
        this.sizeValidator = validator;
        this.filtersSpecification = filtersSpecification;
    }

    //region ------------------------------- Read ----------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.SIZE_GROUP_CARD)
    public ResponseWrapper<Slice<SizeGroupDto>> getAll(@Valid  @RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(sizeGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.SIZE_GROUP_CARD)
    public ResponseWrapper<SizeGroupDto> getById(@PathVariable UUID id) {
        return sizeGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Size Group not found: " + id));
    }
    //endregion

    //region ------------------------------- Create ----------------------------------
    @PostMapping
    public ResponseWrapper<String> create(@Valid @RequestBody SingleStringRequestDTo incoming) {
        /// Validate
        sizeValidator.validate(incoming.name());
        /// Response
        sizeGroupService.save(incoming.name());

        return ResponseWrapper.success("Created");
    }
    //endregion

    //region ------------------------------- Update ----------------------------------
    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody SingleStringRequestDTo incoming) {
        //update
        sizeGroupService.update(id, incoming.name());
        //response
        return ResponseWrapper.success("Size Group updated successfully");
    }

    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = sizeGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Size Group not found: " + id);
    }
    //endregion
}
