package vasp.backend.service.stock.barcode;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.barcode.StockBarcodeCreateDto;
import vasp.backend.dto.stock.barcode.StockBarcodeDto;
import vasp.backend.dto.stock.barcode.StockBarcodeUpdateDto;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.BarcodeTypes;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.barcode.StockBarcodeRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

import static vasp.backend.util.JsonPatchUtil.applyAndValidate;

@Service
public class StockBarcodeService extends BaseService<StockBarcode, StockBarcodeRepository> {

    private static final String businessOperation = ModuleItemEnum.BARCODE_DEFINITION_CARD.name();
    private final StockBarcodeRepository barcodeRepository;
    private final EntityManager entityManager;

    public StockBarcodeService(
            PrivilegeService privilegeService,
            UserService userService, StockBarcodeRepository barcodeRepository, EntityManager entityManager) {
        super(barcodeRepository, privilegeService, userService);
        this.barcodeRepository = barcodeRepository;
        this.entityManager = entityManager;
    }

    //region ------------------------------- Read ----------------------------------
    @Transactional(readOnly = true)
    public Page<StockBarcodeDto> getAll(Specification<StockBarcode> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable).map(StockBarcodeDto::fromEntity);
    }


    @Transactional(readOnly = true)
    public Optional<StockBarcodeDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(StockBarcodeDto::fromEntity);
    }

    //endregion
    // ------------------------------- Actions --------------------------------
    public boolean checkByCode(String code) {
        return barcodeRepository.existsByBarcode(code);
    }

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }


    @Transactional
    public StockBarcodeDto save(StockBarcodeCreateDto createDto) {

        StockBarcode barcode = new StockBarcode();
        barcode.setBarcode(createDto.barcode());
        barcode.setBarcodeType(createDto.barcodeType());
        barcode.setStock(ref(Stock.class, createDto.stockId()));
        barcode.setUnit(ref(Unit.class, createDto.unitId()));
        barcode.setSize(ref(Size.class, createDto.sizeId()));
        barcode.setColor(ref(Color.class, createDto.colorId()));

        return StockBarcodeDto.fromEntity(saveWithCreatePrivilege(businessOperation, barcode));
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }


    @Transactional
    public void update(UUID id, StockBarcodeUpdateDto patch) {
        //Find Entity
        StockBarcode barcode = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Barcode not found: " + id));
        //Apply changes
        JsonNullableUtils.changeIfPresent(patch.barcode(),barcode::setBarcode);
        JsonNullableUtils.changeIfPresent(patch.barcodeType(),barcode::setBarcodeType);
        //References
        applyReferenceIfPresent(patch.unitId(), Unit.class, barcode::setUnit);
        applyReferenceIfPresent(patch.colorId(), Color.class, barcode::setColor);
        applyReferenceIfPresent(patch.sizeId(), Size.class, barcode::setSize);
        //Save
        repository.save(barcode);
    }


    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    // -----------------------------BUSINESS OPERATION --------------------------------
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
