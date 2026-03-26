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
import vasp.backend.dto.customer.address.AddressCreateStandaloneDto;
import vasp.backend.dto.customer.address.AddressDto;
import vasp.backend.dto.customer.address.AddressUpdateDto;
import vasp.backend.entities.customer.Address;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.customer.AddressService;
import vasp.backend.validator.Validator;

import java.util.UUID;

@RestController
@RequestMapping("/api/address")
public class AddressController {
    private final AddressService addressService;
    private final Validator<AddressCreateStandaloneDto> createStandaloneDtoValidator;


    private final SearchSpecification<Address> filtersSpecification;

    public AddressController(AddressService addressService, Validator<AddressCreateStandaloneDto> createStandaloneDtoValidator, SearchSpecification<Address> filtersSpecification) {
        this.addressService = addressService;
        this.createStandaloneDtoValidator = createStandaloneDtoValidator;
        this.filtersSpecification = filtersSpecification;
    }

    //-------------------------------Read ------------------------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.ADDRESS_DEFINITION_CARD)
    public ResponseWrapper<Slice<AddressDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("address").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(addressService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.ADDRESS_DEFINITION_CARD)
    public ResponseWrapper<AddressDto> getById(@PathVariable UUID id) {
        return addressService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Address not found: " + id));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.ADDRESS_DEFINITION_CARD)
    public ResponseWrapper<AddressDto> create(@Valid @RequestBody AddressCreateStandaloneDto incoming) {
        ///Validate
        createStandaloneDtoValidator.validate(incoming);

        AddressDto savedDto = addressService.save(incoming);
        return ResponseWrapper.success(savedDto);
    }

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.ADDRESS_DEFINITION_CARD)
    public ResponseWrapper<String> update(@PathVariable UUID id,@Valid @RequestBody AddressUpdateDto patch) {
        addressService.update(id, patch);
        return ResponseWrapper.success("Address updated successfully");
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.ADDRESS_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = addressService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Customer not found: " + id);
    }
}
