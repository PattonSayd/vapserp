package vasp.backend.service;

import jakarta.validation.Valid;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.tax.TaxCreateDto;
import vasp.backend.dto.tax.TaxDto;
import vasp.backend.dto.tax.TaxUpdateDto;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.TaxRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class TaxService extends BaseService<Tax, TaxRepository> {

    private static final String businessOperation = ModuleItemEnum.TAX_DEFINITION_CARD.name();

    /**
     * Constructor for TaxService
     *
     * @param repository       TaxRepository for data access
     * @param privilegeService PrivilegeService for security checks
     * @param userService      UserService for user context
     */
    public TaxService( TaxRepository repository,PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    /**
     * Retrieve a paginated list of Taxes with security checks and convert to DTOs
     *
     * @param searchSpecification Specification for filtering Taxes
     * @param pageable            Pageable object for pagination and sorting
     * @return Page of TaxDto
     */
    @Transactional(readOnly = true)
    public Page<TaxDto> getAll(Specification<Tax> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable).map(TaxDto::fromEntity);
    }

    /**
     * Retrieve a TaxDto by its ID with security checks
     *
     * @param id UUID of the Tax to retrieve
     * @return Optional containing the TaxDto if found and accessible, otherwise empty
     */
    @Transactional(readOnly = true)
    public Optional<TaxDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(TaxDto::fromEntity);
    }

    /**
     * Save a new Tax entity after checking for duplicates
     *
     * @param dto TaxCreateDto containing data for the new Tax
     * @return TaxDto of the saved entity
     * @throws AlreadyExistsException if a Tax with the same name already exists
     */
    @Transactional
    public TaxDto save(TaxCreateDto dto) {

        if (repository.existsByName((dto.name()))) {
            throw new AlreadyExistsException("Tax with name '" + dto.name() + "' already exists.");
        }

        var entity = TaxCreateDto.toEntity(dto);
        var saved = saveWithCreatePrivilege(businessOperation, entity);
        return TaxDto.fromEntity(saved);
    }

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public void update(UUID id, @Valid TaxUpdateDto updateDto) {
        Tax current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Tax not found: " + id));

        JsonNullableUtils.changeIfPresent(updateDto.name(), current::setName);
        JsonNullableUtils.changeIfPresent(updateDto.taxValue(), current::setTaxValue);
        JsonNullableUtils.changeIfPresent(updateDto.taxType(), current::setTaxType);

        repository.save(current);
    }
}
