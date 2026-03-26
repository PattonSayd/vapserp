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
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupCreateDto;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupDto;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupUpdateDto;
import vasp.backend.entities.customer.CustomerSubGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.customer.CustomerSubGroupService;
import vasp.backend.validator.Validator;

import java.util.UUID;


@RestController
@RequestMapping("/api/customer/sub-group")
public class CustomerSubGroupController {

    private final CustomerSubGroupService customerSubGroupService;
    private final Validator<CustomerSubGroupCreateDto> createDtoValidator;

    private final SearchSpecification<CustomerSubGroup> filtersSpecification;

    public CustomerSubGroupController(CustomerSubGroupService customerSubGroupService, Validator<CustomerSubGroupCreateDto> createDtoValidator, SearchSpecification<CustomerSubGroup> filtersSpecification) {
        this.customerSubGroupService = customerSubGroupService;
        this.createDtoValidator = createDtoValidator;
        this.filtersSpecification = filtersSpecification;
    }

    //-------------------------------Read ------------------------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_SUB_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Slice<CustomerSubGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(customerSubGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_SUB_GROUP_DEFINITION_CARD)
    public ResponseWrapper<CustomerSubGroupDto> getById(@PathVariable UUID id) {
        return customerSubGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("SubGroup not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.CUSTOMER_SUB_GROUP_DEFINITION_CARD)
    public ResponseWrapper<CustomerSubGroupDto> create(@Valid @RequestBody CustomerSubGroupCreateDto incoming) {
        //Validate
        createDtoValidator.validate(incoming);

        CustomerSubGroupDto savedDto = customerSubGroupService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_SUB_GROUP_DEFINITION_CARD)
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody CustomerSubGroupUpdateDto patch) {

        customerSubGroupService.update(id, patch);

        return ResponseWrapper.success("Customer Sub Group updated successfully");
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_SUB_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = customerSubGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("SubGroup not found: " + id);
    }
}
