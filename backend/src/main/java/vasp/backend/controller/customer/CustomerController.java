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
import vasp.backend.dto.customer.customer.CustomerCreateDto;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.customer.customer.CustomerListDto;
import vasp.backend.entities.customer.Customer;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.validator.customer.CustomerUpdateDto;

import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("/api/customer")
public class CustomerController {

    private final CustomerService customerService;

    private final SearchSpecification<Customer> filtersSpecification;

    public CustomerController(CustomerService customerService, SearchSpecification<Customer> filtersSpecification) {
        this.customerService = customerService;
        this.filtersSpecification = filtersSpecification;
    }

    //-------------------------------Read ------------------------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<Slice<CustomerListDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("code", "name", "createdAt", "updatedAt", "id"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("code").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(customerService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<CustomerDto> getById(@PathVariable UUID id) {
        return customerService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Customer not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.CUSTOMER_DEFINITION_CARD)
    public ResponseWrapper<CustomerDto> create(@Valid @RequestBody CustomerCreateDto incoming) {


        CustomerDto savedDto = customerService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<CustomerDto> update(
            @PathVariable UUID id,
            @Valid @RequestBody CustomerUpdateDto cst) {
        CustomerDto updatedCustomer = customerService.updateWithCustomPatch(id, cst);
        return ResponseWrapper.success(updatedCustomer);
    }

    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = customerService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Customer not found: " + id);
    }
}
