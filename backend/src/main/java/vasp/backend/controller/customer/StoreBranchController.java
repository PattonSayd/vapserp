package vasp.backend.controller.customer;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.customer.storeBranch.StoreBranchCreateDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchUpdateDto;
import vasp.backend.entities.customer.StoreBranch;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.customer.StoreBranchService;
import vasp.backend.validator.customer.StoreBranchValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/customer/store-branch")
public class StoreBranchController {

    private final StoreBranchService storeBranchService;
    private final StoreBranchValidator storeBranchValidator;

    private final SearchSpecification<StoreBranch> filtersSpecification;

    public StoreBranchController(StoreBranchService storeBranchService, StoreBranchValidator storeBranchValidator, SearchSpecification<StoreBranch> filtersSpecification) {
        this.storeBranchService = storeBranchService;
        this.storeBranchValidator = storeBranchValidator;
        this.filtersSpecification = filtersSpecification;
    }

    //-------------------------------Read ------------------------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.STORE_BRANCH_DEFINITION_CARD)
    public ResponseWrapper<Slice<StoreBranchDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(storeBranchService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.STORE_BRANCH_DEFINITION_CARD)
    public ResponseWrapper<StoreBranchDto> getById(@PathVariable UUID id) {
        return storeBranchService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Store Branch not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.STORE_BRANCH_DEFINITION_CARD)
    public ResponseWrapper<StoreBranchDto> create(@Valid @RequestBody StoreBranchCreateDto incoming) {
        ///Validate
        storeBranchValidator.validate(incoming);

        StoreBranchDto savedDto = storeBranchService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.STORE_BRANCH_DEFINITION_CARD)
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody StoreBranchUpdateDto dto) {
        storeBranchService.update(id, dto);
        return ResponseWrapper.success("Store branch updated successfully");
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.STORE_BRANCH_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = storeBranchService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Customer not found: " + id);
    }
}
