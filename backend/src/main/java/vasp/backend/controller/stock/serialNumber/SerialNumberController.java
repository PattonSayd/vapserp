package vasp.backend.controller.stock.serialNumber;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.serialNumber.SerialNumberBatchCreateDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberCreateDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberDto;
import vasp.backend.entities.stock.serialNumber.SerialNumber;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.serialNumbers.SerialNumberService;
import vasp.backend.validator.Validator;

import java.util.List;
import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/stock/serial-number")
public class SerialNumberController {
    private final SerialNumberService serialNumberService;
    private final SearchSpecification<SerialNumber> filtersSpecification;
    private final Validator<SerialNumberCreateDto> validator;
    private final Validator<SerialNumberBatchCreateDto> listValidator;

    public SerialNumberController(SerialNumberService serialNumberService,
                                  SearchSpecification<SerialNumber> filtersSpecification,
                                  Validator<SerialNumberCreateDto> validator, Validator<SerialNumberBatchCreateDto> listValidator) {
        this.serialNumberService = serialNumberService;
        this.filtersSpecification = filtersSpecification;
        this.validator = validator;
        this.listValidator = listValidator;
    }


    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.SERIAL_NUMBER_DEFINITION_CARD)
    public ResponseWrapper<Slice<SerialNumberDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("serial", "createdAt", "updatedAt"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("serial").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(serialNumberService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    public ResponseWrapper<SerialNumberDto> getById(@PathVariable UUID id) {
        return serialNumberService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Serial number not found: " + id));
    }


    @PostMapping
    @BusinessOperation(ModuleItemEnum.SERIAL_NUMBER_DEFINITION_CARD)
    public ResponseWrapper<SerialNumberDto> create(@Valid @RequestBody SerialNumberCreateDto dto) {
        /// Validate
        validator.validate(dto);
        /// Response
        return ResponseWrapper.success(serialNumberService.save(dto));
    }

    @PostMapping("/batch")
    @BusinessOperation(ModuleItemEnum.SERIAL_NUMBER_DEFINITION_CARD)
    public ResponseWrapper<List<SerialNumberDto>> create(@Valid @RequestBody SerialNumberBatchCreateDto dto) {
        /// Validate
        listValidator.validate(dto);
        /// Response
        return ResponseWrapper.success(serialNumberService.saveList(dto));
    }

    @PutMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.SERIAL_NUMBER_DEFINITION_CARD)
    public ResponseWrapper<SerialNumberDto> update(@PathVariable UUID id, @RequestBody SerialNumberCreateDto incoming) {
        return ResponseWrapper.success(serialNumberService.update(id, incoming));
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.SERIAL_NUMBER_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = serialNumberService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Serial number not found: " + id);
    }
}
