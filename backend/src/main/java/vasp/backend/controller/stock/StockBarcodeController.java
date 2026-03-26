package vasp.backend.controller.stock;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.github.fge.jsonpatch.JsonPatch;
import com.github.fge.jsonpatch.JsonPatchException;
import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.barcode.StockBarcodeCreateDto;
import vasp.backend.dto.stock.barcode.StockBarcodeDto;
import vasp.backend.dto.stock.barcode.StockBarcodeUpdateDto;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.barcode.StockBarcodeService;
import vasp.backend.validator.stock.StockBarcodeValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/stock/barcode")
public class StockBarcodeController {

    private final StockBarcodeService barcodeService;
    private final StockBarcodeValidator barcodeValidator;
    private final SearchSpecification<StockBarcode> filtersSpecification;

    public StockBarcodeController(StockBarcodeService barcodeService,
                                  StockBarcodeValidator barcodeValidator,
                                  SearchSpecification<StockBarcode> filtersSpecification) {
        this.barcodeService = barcodeService;
        this.barcodeValidator = barcodeValidator;
        this.filtersSpecification = filtersSpecification;
    }

    //region ------------------------------- Read ----------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.BARCODE_DEFINITION_CARD)
    public ResponseWrapper<Slice<StockBarcodeDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("barcode").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(barcodeService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<StockBarcodeDto> getById(@PathVariable UUID id) {
        return barcodeService.findDtoById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Barcode not found: " + id));
    }

    //endregion

    //region ------------------------------- Create ----------------------------------
    @PostMapping
    public ResponseWrapper<StockBarcodeDto> create(@Valid @RequestBody StockBarcodeCreateDto dto) {
        /// Validate
        barcodeValidator.validate(dto);
        /// Response
        return ResponseWrapper.success(barcodeService.save(dto));
    }

    //endregion

    //region ------------------------------- Update ----------------------------------
    @PatchMapping(value = "/{id}", consumes = "application/json-patch+json", produces = MediaType.APPLICATION_JSON_VALUE)
    @BusinessOperation(ModuleItemEnum.BARCODE_DEFINITION_CARD)
    public ResponseWrapper<String> update(@PathVariable UUID id,
                                                   @RequestBody StockBarcodeUpdateDto patch) {
        //update barcode
        barcodeService.update(id, patch);
        //response
        return ResponseWrapper.success("Barcode updated successfully");
    }

    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = barcodeService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Barcode not found: " + id);
    }

    //endregion
}
