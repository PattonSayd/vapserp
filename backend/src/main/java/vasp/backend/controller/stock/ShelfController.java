package vasp.backend.controller.stock;


import com.github.fge.jsonpatch.JsonPatch;
import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.stock.shelf.ShelfCreateDto;
import vasp.backend.dto.stock.shelf.ShelfDto;
import vasp.backend.entities.stock.Shelf;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.stock.ShelfService;
import java.util.Set;
import java.util.UUID;

@RestController
@RequestMapping("api/stock/shelf")
public class ShelfController {


    private final ShelfService shelfService;
    private final SearchSpecification<Shelf> filtersSpecification;


    public ShelfController(ShelfService shelfService, SearchSpecification<Shelf> filtersSpecification) {
        this.shelfService = shelfService;
        this.filtersSpecification = filtersSpecification;
    }

    //region------------------------------- READ ----------------------------------

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.SHELF_DEFINITION_CARD)
    public ResponseWrapper<Slice<ShelfDto>> getAll(@RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var allowedSortProps = Set.of("name", "createdAt", "updatedAt"); // adjust for Stock
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

        return ResponseWrapper.success(shelfService.getAll(spec, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.SHELF_DEFINITION_CARD)
    public ResponseWrapper<ShelfDto> getById(@PathVariable UUID id) {
        return shelfService.findById(id)
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("Shelf not found: " + id));
    }
    //endregion

    //region ------------------------------- Create ----------------------------------

    @PostMapping
    @BusinessOperation(ModuleItemEnum.SHELF_DEFINITION_CARD)
    public ResponseWrapper<ShelfDto> create(@Valid @RequestBody ShelfCreateDto dto) {
        /// Response
        return ResponseWrapper.success(shelfService.save(dto));
    }
    //endregion

    //region ------------------------------- Create ----------------------------------

    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.SHELF_DEFINITION_CARD)
    public ResponseWrapper<ShelfDto> update(@PathVariable UUID id,
                                            @RequestBody JsonPatch patch) {
        return ResponseWrapper.success(shelfService.update(id, patch));
    }

    //endregion

    //region ------------------------------- DELETE ----------------------------------
    @DeleteMapping("/{id}")
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        boolean deleted = shelfService.delete(id);
        return deleted ? ResponseWrapper.success(true) : ResponseWrapper.error("Self found: " + id);
    }
    //endregion
}
