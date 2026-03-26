package vasp.backend.controller.serviceItem;


import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.serviceItem.ServiceItemMainGroupDto;
import vasp.backend.entities.productService.ServiceItemMainGroup;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.serviceItem.ServiceItemMainGroupService;

import java.util.UUID;

@RestController
@RequestMapping("/api/service-item/main-group")
public class ServiceItemMainGroupController {


    private final ServiceItemMainGroupService mainGroupService;
    private final SearchSpecification<ServiceItemMainGroup> filtersSpecification;

    public ServiceItemMainGroupController(ServiceItemMainGroupService stockMainGroupService, SearchSpecification<ServiceItemMainGroup> filtersSpecification) {
        this.mainGroupService = stockMainGroupService;
        this.filtersSpecification = filtersSpecification;
    }

    //region -------------------------------READ ------------------------------------------------

    @PostMapping("/list")
    public ResponseWrapper<Slice<ServiceItemMainGroupDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(mainGroupService.getAll(spec, pageable));
    }


    @GetMapping("/{id}")
    public ResponseWrapper<ServiceItemMainGroupDto> getById(@PathVariable UUID id) {
        return mainGroupService.findById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Service-Item Main Group not found" + id));
    }

    //endregion

    //region -------------------------------CREATE --------------------------------------------
    @PostMapping
    public ResponseWrapper<ServiceItemMainGroupDto> create(@Valid @RequestBody SingleStringRequestDTo incomingRequest) {

        ServiceItemMainGroupDto savedDto = mainGroupService.save(incomingRequest.name());
        return ResponseWrapper.success(savedDto);
    }
    //endregion

    //region ------------------------------- UPDATE --------------------------------------------
    @PutMapping("/{id}")
    public ResponseWrapper<ServiceItemMainGroupDto> update(@PathVariable UUID id, @RequestBody SingleStringRequestDTo incoming) {
        ServiceItemMainGroupDto updatedDto = mainGroupService.updateMainGroup(id, incoming.name());
        return ResponseWrapper.success(updatedDto);
    }
    //endregion

    //region ------------------------------- DELETE --------------------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = mainGroupService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Service-Item Main Group not found: " + id);
    }
    //endregion

}
