package vasp.backend.service.stock;

import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.context.annotation.Lazy;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.price.PriceTypeDto;
import vasp.backend.dto.stock.*;
import vasp.backend.dto.stock.barcode.StockBarcodeDto;
import vasp.backend.dto.stock.barcode.StockBarcodePartialCreateDto;
import vasp.backend.dto.stock.barcode.StockBarcodeUpdateDto;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;
import vasp.backend.dto.stock.stockPrice.StockPriceDto;
import vasp.backend.dto.stock.stockWarehouse.StockWarehouseDto;
import vasp.backend.dto.stock.stockWarehouse.StockWarehousePartialCreateDto;
import vasp.backend.dto.stock.stockWarehouse.StockWarehouseUpdateDto;
import vasp.backend.dto.stock.unit.StockUnitDto;
import vasp.backend.dto.stock.unit.StockUnitPartialCreateDto;
import vasp.backend.dto.stock.unit.StockUnitUpdateDto;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.stock.*;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.StockRepository;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.movement.common.StockMovementService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.service.stock.serialNumbers.SerialNumberService;
import vasp.backend.util.JsonNullableUtils;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

/**
 * The type Stock service.
 */
@Service
public class StockService extends BaseService<Stock, StockRepository> {

    private static final String businessOperation = ModuleItemEnum.PRODUCT_DEFINITION_CARD.name();
    private final EntityManager entityManager;
    private final StockPriceService stockPriceService;
    private final StockImageService stockImageService;
    private final SerialNumberService serialNumberService;
    private final CustomerService customerService;
    private final StockMovementService stockMovementService;

    public StockService(StockRepository repository,
                        PrivilegeService privilegeService,
                        UserService userService,
                        EntityManager entityManager,
                        StockPriceService stockPriceService,
                        StockImageService stockImageService,
                        SerialNumberService serialNumberService,
                        CustomerService customerService,
                        @Lazy StockMovementService stockMovementService) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.stockPriceService = stockPriceService;
        this.stockImageService = stockImageService;
        this.serialNumberService = serialNumberService;
        this.customerService = customerService;
        this.stockMovementService = stockMovementService;
    }

    //region ------------------------------- Read ----------------------------------
    @Transactional(readOnly = true)
    public Page<StockListDto> getAll(Specification<Stock> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(StockListDto::fromEntity);
    }


    @Transactional(readOnly = true)
    public Page<StockListWithPriceAndQuantityDto> getAllWithPrices(Specification<Stock> searchSpecification, Pageable pageable,UUID customerId, List<UUID> warehouseList) {
            // get customer details
            Optional<CustomerDto> customerDto =  customerService.findDtoById(customerId);
            // map stocks to StockListWithPriceAndQuantityDto with prices
           return findAllSecuredPage(searchSpecification, pageable)
                    .map(entity-> {

                        BigDecimal stockPrice = BigDecimal.ZERO;

                        if(customerDto.isPresent()) {
                            // get price type from customer
                            PriceTypeDto priceType =  customerDto.get().priceType();
                            // get price for stock
                             stockPrice = stockPriceService
                                    .findDtoByStockIdAndPriceTypeId(entity.getId(), priceType.id())
                                    .map(StockPrice::getPrice)
                                    .orElse(BigDecimal.ZERO);
                        }
                        //UNITS
                        var unitDtos = entity.getUnits().stream()
                                .map(StockUnitDto::fromEntity)
                                .toList();

                        BigDecimal quantity = BigDecimal.ZERO;

                        if(warehouseList.isEmpty()){
                           quantity =   stockMovementService.getAvailableStockWithoutWarehouse(entity.getId()).balance();
                        }else{
                           quantity =   stockMovementService.getAvailableStockByWarehouseList(entity.getId(),warehouseList);
                        }

                        //Warehouses
                        var warehouses = entity.getWarehouses().stream()
                                .map(StockWarehouseDto::fromEntity)
                                .toList();

                        //Images
                        var images = stockImageService.getStockImages(entity.getId());

                        // map to StockListWithPriceAndQuantityDto
                        return StockListWithPriceAndQuantityDto.fromEntity(entity, stockPrice, quantity,unitDtos,images,warehouses);
                    });// .map(StockListWithPriceAndQuantityDto::fromEntity);
    }


    /// Method to check Stock by name
    /// @return Boolean
    public boolean checkStockByCode(String code) {
        return repository.existsByCode(code);
    }

    @Transactional(readOnly = true)
    public Optional<StockDto> findDtoById(UUID id) {
        return getEntityDetails(findByIdSecured(id, null)
                .orElseThrow(() -> new NotFoundException("Stock not found : " + id)));
    }

    /// Retrieves detailed information of a Stock entity and maps it to a StockDto.
    /// @param entity Stock entity
    /// @return Optional containing StockDto if entity is not null, otherwise empty Optional
    /// */
    private Optional<StockDto> getEntityDetails(Stock entity) {
        //CHECK NULL
        if (entity == null) {
            return Optional.empty();
        }
        //UNITS
        var unitDtos = entity.getUnits().stream()
                .map(StockUnitDto::fromEntity)
                .toList();

        //Barcodes
        var barcodes = entity.getBarcodes().stream()
                .map(StockBarcodeDto::fromEntity)
                .toList();
        //Warehouses
        var warehouses = entity.getWarehouses().stream()
                .map(StockWarehouseDto::fromEntity)
                .toList();

        //Prices
        var prices = entity.getPrices().stream()
                .map(StockPriceDto::fromEntity)
                .toList();

        //Images
        var images = stockImageService.getStockImages(entity.getId());

        //Serial Numbers
        var serialNumbers = serialNumberService.getSerialNumbersByStockId(entity.getId());

        return Optional.of(StockDto.fromEntity(entity, unitDtos, barcodes, warehouses, prices, images, serialNumbers));
    }

    /* ------------------------------- Actions -------------------------------- */

    /// Deletes a Stock entity by its ID if the user has the necessary privileges.
    ///
    /// @param id UUID of the stock to be deleted
    ///
    /// @return boolean indicating whether the deletion was successful
    @Transactional
    public boolean deleteStock(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /// Creates a new Stock entity from the provided StockCreateDto, saves it to the database,
    /// and returns the corresponding StockDto.
    @Transactional
    public void saveStock(StockCreateDto dto) {
        Stock stock = StockCreateDto.toEntity(dto);
        /// assign Main Group
        stock.setMainGroup(ref(StockMainGroup.class, dto.mainGroupId()));
        /// assign Sub Group
        stock.setSubGroup(ref(StockSubGroup.class, dto.subGroupId()));
        /// Color Group
        stock.setColorGroup(ref(ColorGroup.class, dto.colorGroupId()));
        /// Size Group
        stock.setSizeGroup(ref(SizeGroup.class, dto.sizeGroupId()));
        /// Manufacturer
        stock.setManufacturer(ref(Manufacturer.class, dto.manufacturerId()));
        /// Shelf
        stock.setShelf(ref(Shelf.class, dto.shelfId()));
        /// Supplier
        stock.setSupplier(ref(Customer.class, dto.supplierId()));
        /// Brand
        stock.setBrand(ref(StockBrand.class, dto.brandId()));
        /// Save Units
        if (dto.stockUnits() != null && !dto.stockUnits().isEmpty()) {
            stock.setUnits(createStockUnits(dto, stock));
        }
        /// Category
        if (dto.categoryId() != null) {
            stock.setCategory(ref(StockCategory.class, dto.categoryId()));
        }
        /// Tax
        if (dto.taxId() != null) {
            stock.setTax(ref(Tax.class, dto.taxId()));
        }
        /// Save Barcodes
        if (dto.barcodes() != null && !dto.barcodes().isEmpty()) {
            stock.setBarcodes(createBarcodes(dto, stock));
        }
        /// Save Warehouses
        if (dto.warehouses() != null && !dto.warehouses().isEmpty()) {
            stock.setWarehouses(createStockWarehouses(dto, stock));
        }
        ///Save Prices
        if (dto.prices() != null && !dto.prices().isEmpty()) {
            stockPriceService.createStockPrices(dto.prices(), stock);
        }
         /// save stock
        saveWithCreatePrivilege(businessOperation, stock);
    }

    private List<StockUnit> createStockUnits(StockCreateDto dto, Stock stock) {
        /// Save Stock units
        return dto.stockUnits().stream()
                .map(request ->
                        StockUnitPartialCreateDto.toEntity(request,
                                ref(Unit.class, request.unitId()), stock)).toList();

    }

    /// Save Stock warehouses
    ///
    /// @param dto   StockCreateDto
    /// @param stock Stock entity
    ///
    /// @return List of StockWarehouse entities
    private List<StockWarehouse> createStockWarehouses(StockCreateDto dto, Stock stock) {
        /// Save Stock units
        return dto.warehouses().stream()
                .map(request ->
                        StockWarehousePartialCreateDto.toEntity(request, ref(Warehouse.class, request.warehouseId()), stock)).toList();

    }

    private List<StockBarcode> createBarcodes(StockCreateDto dto, Stock stock) {
        /// Save Stock barcodes
        return dto.barcodes().stream().map(request -> StockBarcodePartialCreateDto.toEntity(
                request,
                ref(Unit.class, request.unitId()),
                stock,
                ref(Color.class, request.colorId()),
                ref(Size.class, request.sizeId())
        )).toList();
    }

    /// Utility method to get a reference to an entity by its type and ID.
    /// This method helps in setting up relationships without loading the entire entity.
    ///
    /// @param type Class of the entity
    /// @param id   UUID of the entity
    /// @param <E>  Type parameter for the entity class
    ///
    /// @return Reference to the entity or null if the ID is null
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    /// Updates an existing Stock entity identified by the given ID with the details from the incoming Stock object.
    /// The method checks for necessary privileges before performing the update.
    ///
    /// @param id       UUID of the stock to be updated
    /// @param incoming Stock object containing the updated details
    @Transactional
    public void updateStock(UUID id, StockUpdateDto incoming) {

        Stock existingStock = repository.findById(id).orElseThrow(() -> new NotFoundException("Stock not found: " + id));

        JsonNullableUtils.changeIfPresent(incoming.code(), existingStock::setCode);
        JsonNullableUtils.changeIfPresent(incoming.name(), existingStock::setName);
        JsonNullableUtils.changeIfPresent(incoming.shortName(), existingStock::setShortName);
        JsonNullableUtils.changeIfPresent(incoming.foreignName(), existingStock::setForeignName);
        JsonNullableUtils.changeIfPresent(incoming.canBelowZero(), existingStock::setCanBelowZero);
        JsonNullableUtils.changeIfPresent(incoming.weightProduct(), existingStock::setWeightProduct);
        JsonNullableUtils.changeIfPresent(incoming.serialNumberTracking(), existingStock::setSerialNumberTracking);
        JsonNullableUtils.changeIfPresent(incoming.trackingPartialNumber(), existingStock::setTrackingPartialNumber);
        JsonNullableUtils.changeIfPresent(incoming.trackingByColor(), existingStock::setTrackingByColor);
        JsonNullableUtils.changeIfPresent(incoming.trackingBySize(), existingStock::setTrackingBySize);
        JsonNullableUtils.changeIfPresent(incoming.availableForOrder(), existingStock::setAvailableForOrder);
        JsonNullableUtils.changeIfPresent(incoming.availableForSale(), existingStock::setAvailableForSale);
        JsonNullableUtils.changeIfPresent(incoming.availableForPurchase(), existingStock::setAvailableForPurchase);
        JsonNullableUtils.changeIfPresent(incoming.availableForReturn(), existingStock::setAvailableForReturn);
        JsonNullableUtils.changeIfPresent(incoming.oddOnly(), existingStock::setOddOnly);
        JsonNullableUtils.changeIfPresent(incoming.minLevel(), existingStock::setMinLevel);
        JsonNullableUtils.changeIfPresent(incoming.maxLevel(), existingStock::setMaxLevel);
        JsonNullableUtils.changeIfPresent(incoming.margin(), existingStock::setMargin);
        JsonNullableUtils.changeIfPresent(incoming.isDisabled(), existingStock::setDisabled);
        JsonNullableUtils.changeIfPresent(incoming.useExpiredDate(), existingStock::setUseExpiredDate);
        // Copy non-null and present properties from incoming to existingStock
        if(incoming.stockUnits() != null && !incoming.stockUnits().isEmpty()) {
            changeStockUnits(incoming, existingStock);
        }
        if(incoming.barcodes() != null && !incoming.barcodes().isEmpty()) {
            changeStockBarcodes(incoming, existingStock);
        }
        if(incoming.warehouses() != null && !incoming.warehouses().isEmpty()) {
            changeWarehouses(incoming, existingStock);
        }
         //save
         repository.save(existingStock);
    }

    private  void changeStockUnits(StockUpdateDto incoming, Stock existingStock) {
        for(JsonPatchRequest<StockUnitUpdateDto> patch : incoming.stockUnits()) {
            var dto = patch.getValue();
            var op = patch.getOperation();

                if(op == JsonPatchRequest.Operation.REMOVE) {
                    existingStock.getUnits().removeIf(u -> u.getId().equals(dto.id().get()));
                }else{
                    StockUnit stockUnit = new StockUnit();
                    stockUnit.setStock(existingStock);
                    //Set properties
                    JsonNullableUtils.changeIfPresent(dto.capacity(),stockUnit::setCapacity);
                    JsonNullableUtils.changeIfPresent(dto.id(),stockUnit::setId);
                    JsonNullableUtils.changeIfPresent(dto.grossWeight(),stockUnit::setGrossWeight);
                    JsonNullableUtils.changeIfPresent(dto.netWeight(),stockUnit::setNetWeight);
                    JsonNullableUtils.changeIfPresent(dto.coefficient(),stockUnit::setCoefficient);
                    JsonNullableUtils.changeIfPresent(dto.mainUnit(),stockUnit::setMainUnit);
                    //reference properties
                    applyReferenceIfPresent(patch.getValue().unitId(), Unit.class, stockUnit::setUnit);
                    //Add or update
                    existingStock.getUnits().add(stockUnit);
                }
            }
    }

    private  void changeStockBarcodes(StockUpdateDto incoming, Stock existingStock) {
        for(JsonPatchRequest<StockBarcodeUpdateDto> patch : incoming.barcodes()) {
            var dto = patch.getValue();
            var op = patch.getOperation();

            if(op == JsonPatchRequest.Operation.REMOVE) {
                existingStock.getUnits().removeIf(u -> u.getId().equals(dto.id().get()));
            }else {
                StockBarcode stockBarcode = new StockBarcode();
                stockBarcode.setStock(existingStock);
                //Set properties
                JsonNullableUtils.changeIfPresent(patch.getValue().id(),stockBarcode::setId);
                JsonNullableUtils.changeIfPresent(patch.getValue().barcode(),stockBarcode::setBarcode);
                JsonNullableUtils.changeIfPresent(patch.getValue().barcodeType(),stockBarcode::setBarcodeType);
                //reference properties
                applyReferenceIfPresent(patch.getValue().unitId(), Unit.class, stockBarcode::setUnit);
                //Add or update
                existingStock.getBarcodes().add(stockBarcode);
            }
        }
    }

    private  void changeWarehouses(StockUpdateDto incoming, Stock existingStock) {
        for(JsonPatchRequest<StockWarehouseUpdateDto> patch : incoming.warehouses()) {
            var dto = patch.getValue();
            var op = patch.getOperation();

            if(op == JsonPatchRequest.Operation.REMOVE) {
                existingStock.getUnits().removeIf(u -> u.getId().equals(dto.id().get()));
            }else {
                StockWarehouse warehouse = new StockWarehouse();
                warehouse.setStock(existingStock);
                //Set properties
                JsonNullableUtils.changeIfPresent(patch.getValue().id(),warehouse::setId);
                JsonNullableUtils.changeIfPresent(patch.getValue().minLevel(),warehouse::setMinLevel);
                JsonNullableUtils.changeIfPresent(patch.getValue().maxLevel(),warehouse::setMaxLevel);
                JsonNullableUtils.changeIfPresent(patch.getValue().availableForOrder(),warehouse::setAvailableForOrder);
                JsonNullableUtils.changeIfPresent(patch.getValue().availableForSale(),warehouse::setAvailableForSale);
                JsonNullableUtils.changeIfPresent(patch.getValue().availableForPurchase(),warehouse::setAvailableForPurchase);
                JsonNullableUtils.changeIfPresent(patch.getValue().availableForReturn(),warehouse::setAvailableForReturn);
                //Add or update
                existingStock.getWarehouses().add(warehouse);
            }
        }
    }
    // -----------------------------BUSINESS OPERATION --------------------------------

    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID stockId) {
        return repository.existsById(stockId);
    }

    @Transactional(readOnly = true)
    public StockMainGroupDto findMainGroupBySubGroupId(UUID uuid) {
        StockMainGroup main = repository.findMainGroupBySubGroupId(uuid)
                .orElseThrow(() -> new NotFoundException("Sub group not found: " + uuid));
        return StockMainGroupDto.fromEntity(main);
    }
}
