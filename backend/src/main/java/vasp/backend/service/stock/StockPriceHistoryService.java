package vasp.backend.service.stock;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.stockPrice.StockPriceHistoryCreateDto;
import vasp.backend.dto.stock.stockPrice.StockPriceHistoryDto;
import vasp.backend.entities.stock.StockPrice;
import vasp.backend.entities.stock.StockPriceHistory;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.stock.StockPriceHistoryRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
public class StockPriceHistoryService extends BaseService<StockPriceHistory, StockPriceHistoryRepository> {

    private static final String businessOperation = ModuleItemEnum.PRICE_LIST_DEFINITION_CARD.name();
    private final EntityManager entityManager;


    public StockPriceHistoryService(StockPriceHistoryRepository repository, PrivilegeService privilegeService, UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<StockPriceHistoryDto> getAll(Specification<StockPriceHistory> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(StockPriceHistoryDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<StockPriceHistoryDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(StockPriceHistoryDto::fromEntity);
    }

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public StockPriceHistoryDto save(StockPriceHistoryCreateDto dto) {
        StockPriceHistory entity = StockPriceHistoryCreateDto.toEntity(dto);

        entity.setStockPrice(ref(StockPrice.class, dto.stockPriceId()));

        // Save entity with privilege check
        StockPriceHistory saved = saveWithCreatePrivilege(businessOperation, entity);

        // Return DTO
        return findDtoById(saved.getId())
                .orElseThrow(() -> new IllegalStateException("StockPrice not found after save, id=" + saved.getId()));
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
}
