package vasp.backend.service.stock;

import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.StockCategoryDto;
import vasp.backend.entities.stock.StockCategory;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.repositories.stock.StockCategoryRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
@Slf4j
public class StockCategoryService extends BaseService<StockCategory, StockCategoryRepository> {

    private static final String businessOperation = ModuleItemEnum.CATEGORY_DEFINITION_CARD.name();
    private final StockCategoryRepository stockCategoryRepository;

    public StockCategoryService(StockCategoryRepository stockCategoryRepository,
                                PrivilegeService privilegeService,
                                UserService userService) {
        super(stockCategoryRepository, privilegeService, userService);
        this.stockCategoryRepository = stockCategoryRepository;
    }

    // ------------------------------- Read ----------------------------------
    @Transactional(readOnly = true)
    public Page<StockCategoryDto> getAll(Specification<StockCategory> searchSpecification, Pageable pageable) {
        log.info("Units retrieval requested");
        return findAllSecuredPage(searchSpecification, pageable).map(StockCategoryDto::fromEntity);
    }

    /** Method to fetch Stock Category by id
     * @param id UUID of the Stock Category
     * @return Optional of StockCategoryDto
     */
    @Transactional(readOnly = true)
    public Optional<StockCategoryDto> findDtoById(UUID id) {
        log.info("Stock Category fetched with id: {}", id);
        return findByIdSecured(id, null).map(StockCategoryDto::fromEntity);
    }

    // ------------------------------- Actions --------------------------------

    /** Method to delete Stock Category by id
    * @param id UUID of the Stock Category
    * @return boolean indicating success or failure
    */
    @Transactional
    public boolean delete(UUID id) {
        log.info("Stock category: delete id: {}", id);
        return deleteWithPrivilege(businessOperation, id);
    }

    /** Method to save a new Stock Category
     * @param categoryName Name of the Stock Category
     * @return StockCategoryDto of the saved entity
     */
    @Transactional
    public StockCategoryDto save(String categoryName) {


        StockCategory category = new StockCategory();
        category.setName(categoryName);
        return StockCategoryDto.fromEntity(saveWithCreatePrivilege(businessOperation,category));
    }

    /** Method to update an existing Stock Category
     * @param id UUID of the Stock Category to be updated
     * @param name New name for the Stock Category
     * @return StockCategoryDto of the updated entity
     * @throws AlreadyExistsException if a category with the same name already exists
     * @throws IllegalArgumentException if the category with the given id is not found
     */
    @Transactional
    public StockCategoryDto update(UUID id, String name) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            //Check name before update
            if(checkByName(name)){
                throw  new AlreadyExistsException("Stock category already exists: " + name);
            }

            existing.setName(name);
        }).map(StockCategoryDto::fromEntity)
                .orElseThrow(() -> new IllegalArgumentException("Stock category not found: " + id));
    }

    // -----------------------------BUSINESS OPERATION --------------------------------

    /** Method to check Stock Category by name
     * @param name Name of the Stock Category
     * @return boolean indicating existence
     */
    public boolean checkByName(String name) {
        return stockCategoryRepository.existsByName(name);
    }


    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
