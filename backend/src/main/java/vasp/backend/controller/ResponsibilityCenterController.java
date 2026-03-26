package vasp.backend.controller;


import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.ResponsibilityCenterDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.service.ResponsibilityCenterService;
import vasp.backend.service.SearchSpecification;

@RestController
@RequestMapping("/api/responsibility-center")
public class ResponsibilityCenterController {


    private final ResponsibilityCenterService rsService;
    private final SearchSpecification<ResponsibilityCenter> filtersSpecification;

    public ResponsibilityCenterController(ResponsibilityCenterService rsService,
                                          SearchSpecification<ResponsibilityCenter> filtersSpecification) {
        this.rsService = rsService;
        this.filtersSpecification = filtersSpecification;
    }


    @PostMapping("/list")
    public ResponseWrapper<Slice<ResponsibilityCenterDto>> getAll(@RequestBody PaginationAndFilter request) {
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

        return ResponseWrapper.success(rsService.getAll(spec, pageable));
    }

    @PostMapping
    public ResponseWrapper<ResponsibilityCenterDto> create(@Valid @RequestBody SingleStringRequestDTo incomingRequest) {

        return ResponseWrapper.success(rsService.save(incomingRequest.name()));
    }

}
