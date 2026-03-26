package vasp.backend.service.price;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.persistence.EntityManager;
import jakarta.validation.constraints.NotNull;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.price.PriceTypeExpressionCreateDto;
import vasp.backend.dto.price.PriceTypeExpressionDto;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.price.PriceTypeExpression;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.price.PriceTypeExpressionRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

import static vasp.backend.util.JsonPatchUtil.applyAndValidate;

@Service
@Transactional
public class PriceTypeExpressionService extends BaseService<PriceTypeExpression, PriceTypeExpressionRepository> {
    private static final String businessOperation = ModuleItemEnum.PRICE_LIST_DEFINITION_CARD.name();
    private final EntityManager entityManager;
    private final PriceTypeService priceTypeService;


    public PriceTypeExpressionService(
            PriceTypeExpressionRepository repository,
            PrivilegeService privilegeService,
            UserService userService, EntityManager entityManager, PriceTypeService priceTypeService) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.priceTypeService = priceTypeService;
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<PriceTypeExpressionDto> getAll(Specification<PriceTypeExpression> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(PriceTypeExpressionDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<PriceTypeExpressionDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return repository.findById(id).map(PriceTypeExpressionDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public boolean existsById(UUID id) {
        return repository.existsById(id);
    }

    //---------------------------Action------------------------------------------------------

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public PriceTypeExpressionDto save(PriceTypeExpressionCreateDto priceTypeExpressionDto) {
        PriceTypeExpression priceTypeExpression = new PriceTypeExpression();

        if (priceTypeExpressionDto.ctPriceTypeId() == null) {
            throw new NotFoundException("Price type is required");
        }
        if (!priceTypeService.existsById(priceTypeExpressionDto.ctPriceTypeId())) {
            throw new NotFoundException("Price type not found: " + priceTypeExpressionDto.ctPriceTypeId());
        }
        priceTypeExpression.setCtPriceType(ref(PriceType.class, priceTypeExpressionDto.ctPriceTypeId()));
        priceTypeExpression.setOperator(priceTypeExpressionDto.operatorEnum());
        priceTypeExpression.setValue(priceTypeExpressionDto.value());

        var saved = saveWithCreatePrivilege(businessOperation, priceTypeExpression);
        return PriceTypeExpressionDto.fromEntity(saved);
    }

    @Transactional
    public PriceTypeExpressionDto update(UUID id, JsonPatch patch) {
        PriceTypeExpression current = repository.findById(id).orElseThrow(() -> new NotFoundException("Price type expression not found: " + id));

        PriceTypeExpressionDto patched = applyAndValidate(patch, PriceTypeExpressionDto.fromEntity(current), PriceTypeExpressionDto.class);

        var entity = PriceTypeExpressionDto.toEntity(patched);
        var saved = repository.save(entity);
        return PriceTypeExpressionDto.fromEntity(saved);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsByCtPriceTypeIdAndOperator(@NotNull UUID uuid, @NotNull PriceTypeExpressionOperatorEnum priceTypeExpressionOperatorEnum) {
        return repository.existsByCtPriceTypeIdAndOperator(uuid, priceTypeExpressionOperatorEnum);
    }
}
