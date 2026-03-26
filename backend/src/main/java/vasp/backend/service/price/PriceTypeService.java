package vasp.backend.service.price;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.price.PriceTypeCreateDto;
import vasp.backend.dto.price.PriceTypeDto;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.price.PriceTypeExpression;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.PriceCalculationType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.price.PriceTypeRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

import static vasp.backend.util.JsonPatchUtil.applyAndValidate;

@Service
@Transactional
public class PriceTypeService extends BaseService<PriceType, PriceTypeRepository> {
    private static final String businessOperation = ModuleItemEnum.PRICE_LIST_DEFINITION_CARD.name();
    private final EntityManager entityManager;

    public PriceTypeService(
            PriceTypeRepository repository,
            PrivilegeService privilegeService,
            UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    /*-------------------------------Read ---------------------------- */

    @Transactional(readOnly = true)
    public Page<PriceTypeDto> getAll(Specification<PriceType> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(PriceTypeDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<PriceTypeDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return repository.findById(id).map(PriceTypeDto::fromEntity);
    }

    /*---------------------------Action------------------------------ */

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /**
     * Creates and saves a new PriceType entity based on the provided PriceTypeCreateDto.
     *
     * @param priceTypeDto Data transfer object containing the details for the new PriceType
     * @return PriceTypeDto representing the saved PriceType entity
     * @throws NotFoundException if referenced price type in expression is not found
     */
    @Transactional
    public PriceTypeDto save(PriceTypeCreateDto priceTypeDto) {
        PriceType priceType = new PriceType();
        priceType.setName(priceTypeDto.name());
        priceType.setExpirationDate(priceTypeDto.expirationDate());
        priceType.setIncludeTax(priceTypeDto.includeTax());
        priceType.setCalculationType(priceTypeDto.calculationType());

        if (priceTypeDto.calculationType() == PriceCalculationType.FORMULA && priceTypeDto.expression() != null) {
            PriceTypeExpression expression = new PriceTypeExpression();
            if (priceTypeDto.expression().ctPriceTypeId() == null) {
                throw new NotFoundException("Referenced price type is null");
            }
            if (!repository.existsById(priceTypeDto.expression().ctPriceTypeId())) {
                throw new NotFoundException("Referenced price type not found: " + priceTypeDto.expression().ctPriceTypeId());
            }
            expression.setCtPriceType(ref(PriceType.class, priceTypeDto.expression().ctPriceTypeId()));
            expression.setOperator(priceTypeDto.expression().operatorEnum());
            expression.setValue(priceTypeDto.expression().value());
            priceType.setExpression(expression);
        }

        var saved = saveWithCreatePrivilege(businessOperation, priceType);
        return PriceTypeDto.fromEntity(saved);
    }

    /**
     * Updates an existing PriceType entity identified by the given ID using the provided JSON patch.
     *
     * @param id    UUID of the PriceType to be updated
     * @param patch JsonPatch containing the changes to be applied
     * @return PriceTypeDto representing the updated PriceType entity
     * @throws NotFoundException if the PriceType with the given ID is not found
     */
    @Transactional
    public PriceTypeDto update(UUID id, JsonPatch patch) {
        PriceType current = repository.findById(id).orElseThrow(() -> new NotFoundException("Price type not found: " + id));

        PriceTypeDto patched = applyAndValidate(patch, PriceTypeDto.fromEntity(current), PriceTypeDto.class);

        var entity = PriceTypeDto.toEntity(patched);
        var saved = repository.save(entity);
        return PriceTypeDto.fromEntity(saved);
    }

    /**
     * Checks if a PriceType entity exists with the given ID.
     *
     * @param id UUID of the PriceType to check
     * @return true if a PriceType with the given ID exists, false otherwise
     */
    @Transactional(readOnly = true)
    public boolean existsById(UUID id) {
        return repository.existsById(id);
    }

    /**
     * Checks if the expiration date of the PriceType with the given ID has expired.
     *
     * @param priceTypeId UUID of the PriceType to check
     * @return true if the expiration date has expired, false otherwise
     */
    @Transactional(readOnly = true)
    public boolean checkPriceTypeDateIsExpired(UUID priceTypeId) {
        return repository.checkExpirationDateIsExpired(priceTypeId);
    }


    /**
     * Retrieves a reference to an entity of the specified type and ID.
     *
     * @param type Class of the entity type
     * @param id   UUID of the entity
     * @param <E>  Type of the entity
     * @return Reference to the entity, or null if the ID is null
     */
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }
    /*---------------------------Helper------------------------------------------------------ */
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
