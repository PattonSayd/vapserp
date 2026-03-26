package vasp.backend.service.stock;

import jakarta.persistence.EntityNotFoundException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.brand.StockBrandDto;
import vasp.backend.entities.stock.StockBrand;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.repositories.stock.StockBrandRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;


@Service
@Slf4j
@Transactional
public class StockBrandService extends BaseService<StockBrand, StockBrandRepository> {
    private static final String businessOperation = ModuleItemEnum.BRAND_MODEL_DEFINITION_CARD.name();
    private final StockBrandRepository stockBrandRepository;

    public StockBrandService(StockBrandRepository repository,
                             PrivilegeService privilegeService,
                             StockBrandRepository brandRepository,
                             UserService userService, StockBrandRepository stockBrandRepository
    ) {
        super(repository, privilegeService, userService);
        this.stockBrandRepository = stockBrandRepository;
    }

    //region ------------------------------- Read ----------------------------------
    @Transactional(readOnly = true)
    public Page<StockBrandDto> getAll(Specification<StockBrand> searchSpecification, Pageable pageable) {
        return repository.findAll(searchSpecification, pageable)
                .map(StockBrandDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<StockBrandDto> findById(UUID id) {
        return findByIdSecured(id, null).map(StockBrandDto::fromEntity);
    }

    /// Method to check Stock by name
    /// @return Boolean
    public boolean checkName(String name) {
        return stockBrandRepository.existsByName(name);
    }

    /// Deletes a Stock entity by its ID if the user has the necessary privileges.
    ///
    /// @param id UUID of the stock to be deleted
    /// @return boolean indicating whether the deletion was successful
    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /// Creates and saves a new StockBrand entity with the given name.
    /// The method checks for necessary privileges before performing the save operation.
    ///
    /// @param dto String representing the name of the brand to be created
    @Transactional
    public void save(String dto) {

        if (checkName(dto)) {
            log.error("Brand with name '{}' already exists", dto);
            throw new AlreadyExistsException("Brand with name '" + dto + "' already exists");
        }

        StockBrand brand = new StockBrand();
        brand.setName(dto);
        /// save entity
         saveWithCreatePrivilege(businessOperation, brand);
    }

    /// Updates an existing Stock entity identified by the given ID with the details from the incoming Stock object.
    /// The method checks for necessary privileges before performing the update operation.
    ///
    /// @param id UUID of the stock to be updated
    /// @param incoming Stock object containing the updated details
    public void update(UUID id, String incoming) {
        StockBrand brand = stockBrandRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Brand not found: " + id));

        if (checkName(incoming)) {
            log.error("Brand with name '{}' already exists", incoming);
            throw new AlreadyExistsException("Brand with name '" + incoming + "' already exists");
        }
        //set name
        brand.setName(incoming);
        //save entity
        stockBrandRepository.save(brand);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
