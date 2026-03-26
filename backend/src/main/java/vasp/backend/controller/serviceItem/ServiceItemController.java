package vasp.backend.controller.serviceItem;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.serviceItem.ServiceItemCreateDto;
import vasp.backend.dto.serviceItem.ServiceItemDto;
import vasp.backend.entities.productService.ServiceItem;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.serviceItem.ServiceItemService;
import vasp.backend.validator.serviceItem.ServiceItemValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/service-item")
public class ServiceItemController {

    private final ServiceItemService serviceItemService;
    private final SearchSpecification<ServiceItem> filtersSpecification;
    private final ServiceItemValidator validator;

    public ServiceItemController(ServiceItemService serviceItemService,
                                 SearchSpecification<ServiceItem> filtersSpecification, ServiceItemValidator validator) {
        this.serviceItemService = serviceItemService;
        this.filtersSpecification = filtersSpecification;
        this.validator = validator;
    }

    //region -------------------------------READ ------------------------------------------------

    @PostMapping("/list")
    public ResponseWrapper<Slice<ServiceItemDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(serviceItemService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    public ResponseWrapper<ServiceItemDto> getById(@PathVariable UUID id) {
        return serviceItemService.findById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Service-Item not found" + id));
    }

    //endregion

    //region -------------------------------CREATE --------------------------------------------
    @PostMapping
    public ResponseWrapper<Void> create(@Valid @RequestBody ServiceItemCreateDto incomingRequest) {
        //Validation
        validator.validate(incomingRequest);
        //Save
        serviceItemService.save(incomingRequest);

        return ResponseWrapper.success();
    }
    //endregion

    //region ------------------------------- UPDATE --------------------------------------------
    @PutMapping("/{id}")
    public ResponseWrapper<ServiceItemDto> update(@PathVariable UUID id, @RequestBody SingleStringRequestDTo incoming) {
        ServiceItemDto updatedDto = serviceItemService.updateMainGroup(id, incoming.name());
        return ResponseWrapper.success(updatedDto);
    }
    //endregion

    //region ------------------------------- DELETE --------------------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = serviceItemService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Service-Item not found: " + id);
    }
    //endregion

}
