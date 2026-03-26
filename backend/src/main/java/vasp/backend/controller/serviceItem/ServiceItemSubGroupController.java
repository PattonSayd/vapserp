package vasp.backend.controller.serviceItem;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.serviceItem.ServiceItemSubGroupCreateDto;
import vasp.backend.dto.serviceItem.ServiceItemSubGroupDto;
import vasp.backend.entities.productService.ServiceItemSubGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.serviceItem.ServiceItemSubGroupService;
import vasp.backend.validator.serviceItem.ServiceItemSubGroupValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/service-item/sub-group")
public class ServiceItemSubGroupController {

    private final ServiceItemSubGroupService serviceItemSubGroupService;
    private final SearchSpecification<ServiceItemSubGroup> filtersSpecification;
    private final ServiceItemSubGroupValidator validator;

    public ServiceItemSubGroupController(ServiceItemSubGroupService serviceItemSubGroupService,
                                         SearchSpecification<ServiceItemSubGroup> filtersSpecification, ServiceItemSubGroupValidator validator) {
        this.serviceItemSubGroupService = serviceItemSubGroupService;
        this.filtersSpecification = filtersSpecification;
        this.validator = validator;
    }

    //region -------------------------------READ ------------------------------------------------

    @PostMapping("/list")
    public ResponseWrapper<Slice<ServiceItemSubGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(serviceItemSubGroupService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<ServiceItemSubGroupDto> getById(@PathVariable UUID id) {
        return serviceItemSubGroupService.findById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Service-Item Sub Group not found" + id));
    }

    //endregion

    //region -------------------------------CREATE --------------------------------------------
    @PostMapping
    public ResponseWrapper<ServiceItemSubGroupDto> create(@Valid @RequestBody ServiceItemSubGroupCreateDto incomingRequest) {
        //Validation
        validator.validate(incomingRequest);
        //Response
        return ResponseWrapper.success(serviceItemSubGroupService.save(incomingRequest));
    }
    //endregion

    //region ------------------------------- UPDATE --------------------------------------------
    @PutMapping("/{id}")
    public ResponseWrapper<ServiceItemSubGroupDto> update(@PathVariable UUID id, @RequestBody SingleStringRequestDTo incoming) {
        return ResponseWrapper.success(serviceItemSubGroupService.update(id, incoming.name()));
    }
    //endregion

    //region ------------------------------- DELETE --------------------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = serviceItemSubGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Service-Item not found: " + id);
    }
    //endregion

}