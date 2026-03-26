package vasp.backend.service.stock;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.price.PriceTypeDto;
import vasp.backend.dto.price.PriceTypeExpressionDto;
import vasp.backend.dto.stock.stockPrice.*;
import vasp.backend.entities.Currency;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockPrice;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.PriceCalculationType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.StockPriceRepository;
import vasp.backend.service.price.PriceTypeService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Instant;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.UUID;

import static vasp.backend.util.JsonPatchUtil.applyAndValidate;

@Service
public class StockPriceService extends BaseService<StockPrice, StockPriceRepository> {
    private static final String businessOperation = ModuleItemEnum.PRICE_LIST_DEFINITION_CARD.name();
    private final EntityManager entityManager;
    private final StockPriceHistoryService stockPriceHistoryService;
    private final PriceTypeService priceTypeSevice;

    public StockPriceService(StockPriceRepository repository, PrivilegeService privilegeService, UserService userService, EntityManager entityManager, StockPriceHistoryService stockPriceHistoryService, PriceTypeService priceTypeSevice) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.stockPriceHistoryService = stockPriceHistoryService;
        this.priceTypeSevice = priceTypeSevice;
    }


    @Transactional(readOnly = true)
    public Page<StockPriceListDto> getAll(Specification<StockPrice> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(StockPriceListDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<StockPriceDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(StockPriceDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<List<StockPriceDto>> findDtoByStockId(UUID id) {
        List<StockPrice> stockPrices = repository.findByStockId(id);

        if (stockPrices.isEmpty()) {
            return Optional.empty();
        }

        List<StockPriceDto> dtos = stockPrices.stream()
                .map(StockPriceDto::fromEntity)
                .toList();

        return Optional.of(dtos);
    }

    @Transactional(readOnly = true)
    public Optional<List<StockPriceDto>> findDtoByStockCode(String stockCode) {
        List<StockPrice> stockPrices = repository.findByStockCode(stockCode);

        if (stockPrices.isEmpty()) {
            return Optional.empty();
        }

        List<StockPriceDto> dtos = stockPrices.stream()
                .map(StockPriceDto::fromEntity)
                .toList();

        return Optional.of(dtos);
    }

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public StockPriceDto save(StockPriceCreateDto dto) {

        PriceTypeDto priceType = priceTypeSevice.findDtoById(dto.priceTypeId())
                .orElseThrow(() -> new NotFoundException("PriceType not found : " + dto.priceTypeId()));

        BigDecimal finalPrice = (priceType.calculationType() == PriceCalculationType.MANUAL)
                ? dto.price()
                : calculateFinalPrice(
                findBasePrice(dto, priceType),
                priceType
        );

        StockPrice entity = StockPriceCreateDto.toEntity(dto);

        entity.setStock(ref(Stock.class, dto.stockId()));
        entity.setPriceType(ref(PriceType.class, dto.priceTypeId()));
        entity.setUnit(ref(Unit.class, dto.unitId()));
        entity.setCurrency(ref(Currency.class, dto.currencyId()));
        entity.setPrice(finalPrice);

        // Save entity with privilege check
        StockPrice saved = saveWithCreatePrivilege(businessOperation, entity);

        // Return DTO
        return findDtoById(saved.getId())
                .orElseThrow(() -> new IllegalStateException("StockPrice not found after save, id=" + saved.getId()));
    }

    @Transactional
    public void createStockPrices(List<StockPricePartialCreateDto> prices, Stock stock) {
        for (StockPricePartialCreateDto price : prices) {
            PriceTypeDto priceType = priceTypeSevice.findDtoById(price.priceTypeId())
                    .orElseThrow(() -> new NotFoundException("PriceType not found : " + price.priceTypeId()));

            BigDecimal finalPrice = (priceType.calculationType() == PriceCalculationType.MANUAL)
                    ? price.price()
                    : calculateFinalPrice(
                    prices.stream()
                            .filter(p -> p.priceTypeId() == priceType.expression().ctPriceType().id())
                            .map(StockPricePartialCreateDto::price)
                            .findFirst()
                            .orElse(BigDecimal.valueOf(0)),
                    priceType
            );

            save(new StockPriceCreateDto(
                    stock.getId(),
                    price.priceTypeId(),
                    price.unitId(),
                    price.currencyId(),
                    finalPrice
            ));
        }
    }

    private BigDecimal calculateFinalPrice(BigDecimal basePrice, PriceTypeDto priceType) {
        PriceTypeExpressionDto expr = priceType.expression();
        if (expr == null) throw new IllegalStateException("Expression cannot be null for automatic calculation type");

        return switch (expr.operatorEnum()) {
            case ADDITION -> basePrice.add(expr.value());
            case SUBTRACTION -> basePrice.subtract(expr.value());
            case MULTIPLICATION -> basePrice.multiply(expr.value());
            case DIVISION -> (expr.value().compareTo(BigDecimal.ZERO) != 0)
                    ? basePrice.divide(expr.value(), RoundingMode.HALF_UP)
                    : basePrice;
        };
    }

    private void updateDependentPrices(StockPrice normalPriceEntity) {
        List<StockPrice> dependentPrices = repository.findDependentPrices(
                normalPriceEntity.getStock().getId(),
                normalPriceEntity.getPriceType().getId(),
                normalPriceEntity.getUnit().getId(),
                normalPriceEntity.getCurrency().getId()
        );

        for (StockPrice dep : dependentPrices) {
            BigDecimal oldPrice = dep.getPrice();
            BigDecimal newPrice = calculateFinalPrice(normalPriceEntity.getPrice(), PriceTypeDto.fromEntity(dep.getPriceType()));
            dep.setPrice(newPrice);
            stockPriceHistoryService.save(new StockPriceHistoryCreateDto(dep.getId(), oldPrice, newPrice, Instant.now()));
        }
        repository.saveAll(dependentPrices);
    }

    private BigDecimal findBasePrice(StockPriceCreateDto dto, PriceTypeDto priceType) {
        Optional<StockPrice> base = repository.findByStockIdAndPriceTypeIdAndUnitIdAndCurrencyId(
                dto.stockId(),
                priceType.expression().ctPriceType().id(),
                dto.unitId(),
                dto.currencyId()
        );
        return base.map(StockPrice::getPrice).orElse(BigDecimal.valueOf(0));
    }

    @Transactional
    public StockPriceDto update(UUID id, JsonPatch patch) {
        StockPrice current = repository.findById(id).orElseThrow(() -> new NotFoundException("Stock price not found: " + id));
        BigDecimal oldPrice = current.getPrice();

        StockPriceDto patched = applyAndValidate(patch, StockPriceDto.fromEntity(current), StockPriceDto.class);

        boolean normalPriceChanged = !Objects.equals(current.getPrice(), patched.price());

        var entity = StockPriceDto.toEntity(patched);
        entity.setStock(ref(Stock.class, patched.stock().id()));
        entity.setPriceType(ref(PriceType.class, patched.priceType().id()));
        entity.setUnit(ref(Unit.class, patched.unit().id()));
        entity.setCurrency(ref(Currency.class, patched.currency().id()));


        var saved = repository.save(entity);

        if (normalPriceChanged) {
            updateDependentPrices(saved);
            //add to history
            stockPriceHistoryService.save(new StockPriceHistoryCreateDto(saved.getId(), oldPrice, saved.getPrice(), Instant.now()));
        }

        return StockPriceDto.fromEntity(saved);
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

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public Optional<StockPrice> findDtoByStockIdAndPriceTypeId(UUID stockId, UUID priceTypeId) {
        return repository.findByStockIdAndPriceTypeId(stockId, priceTypeId);
    }
}
