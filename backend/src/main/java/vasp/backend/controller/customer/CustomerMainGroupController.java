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
import vasp.backend.dto.common.PatchSingleStringRequestDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupCreateDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;
import vasp.backend.entities.customer.CustomerMainGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.customer.CustomerMainGroupService;
import vasp.backend.validator.Validator;

import java.util.UUID;


@RestController
@RequestMapping("/api/customer/main-group")
public class CustomerMainGroupController {

    private final CustomerMainGroupService customerMainGroupService;
    private final Validator<CustomerMainGroupCreateDto> createDtoValidator;

    private final SearchSpecification<CustomerMainGroup> filtersSpecification;

    public CustomerMainGroupController(CustomerMainGroupService customerMainGroupService,  Validator<CustomerMainGroupCreateDto> createDtoValidator, SearchSpecification<CustomerMainGroup> filtersSpecification) {
        this.customerMainGroupService = customerMainGroupService;
        this.createDtoValidator = createDtoValidator;
        this.filtersSpecification = filtersSpecification;
    }

    //-------------------------------Read ------------------------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Slice<CustomerMainGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(customerMainGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD)
    public ResponseWrapper<CustomerMainGroupDto> getById(@PathVariable UUID id) {
        return customerMainGroupService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("MainGroup not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD)
    public ResponseWrapper<CustomerMainGroupDto> create(@Valid @RequestBody CustomerMainGroupCreateDto incoming) {
        ///Validate
        createDtoValidator.validate(incoming);

        CustomerMainGroupDto savedDto = customerMainGroupService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping(value = "/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD)
    public ResponseWrapper<String> update(@PathVariable UUID id, @Valid  @RequestBody PatchSingleStringRequestDto patch) {
         ///sent validated to service
        customerMainGroupService.update(id,patch);
        return ResponseWrapper.success();
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_MAIN_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = customerMainGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("MainGroup not found: " + id);
    }
}
