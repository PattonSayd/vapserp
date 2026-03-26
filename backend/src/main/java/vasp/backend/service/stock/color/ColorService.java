package vasp.backend.service.stock.color;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.color.ColorCreateDto;
import vasp.backend.dto.stock.color.ColorDto;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.stock.color.ColorRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
@Transactional
public class ColorService extends BaseService<Color, ColorRepository> {

    private static final String businessOperation = ModuleItemEnum.COLOR_DEFINITION_CARD.name();
    private final ColorRepository colorRepository;

    public ColorService(ColorRepository repository,
                                        PrivilegeService privilegeService,
                                        UserService userService,
                                        ColorRepository colorRepository) {
        super(repository, privilegeService, userService);
        this.colorRepository = colorRepository;
    }

    /* ------------------------------- Read ---------------------------------- */

    /**
     * Retrieves a paginated list of ColorDto based on the provided search specification and pagination details.
     *
     * @param searchSpecification the specification used to filter colors
     * @param pageable            the pagination information
     * @return a page of ColorDto objects
     */
    @Transactional(readOnly = true)
    public Page<ColorDto> getAll(Specification<Color> searchSpecification, Pageable pageable) {
        return   findAllSecuredPage(searchSpecification, pageable)
                 .map(ColorDto::fromEntity);
    }

    /**
     * Finds a ColorDto by its unique identifier.
     *
     * @param id the UUID of the color to find
     * @return an Optional containing the ColorDto if found, or empty if not found
     */
    @Transactional(readOnly = true)
    public Optional<ColorDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(ColorDto::fromEntity);
    }

    /* ------------------------------- Actions -------------------------------- */

    /**
     * Deletes a color by its unique identifier.
     *
     * @param id the UUID of the color to delete
     * @return true if the color was successfully deleted, false otherwise
     */
    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /**
     * Saves a new color based on the provided ColorCreateDto.
     *
     * @param dto the ColorCreateDto containing color details to be saved
     */
    @Transactional
    public void save(ColorCreateDto dto) {
       // Convert DTO to Entity
        Color s = ColorCreateDto.toEntity(dto);
        // Save Entity with privilege check
        saveWithCreatePrivilege(businessOperation, s);
    }

    /**
     * Checks if a color with the specified name exists.
     *
     * @param name the name of the color to check
     * @return true if a color with the given name exists, false otherwise
     */
    public boolean checkByName(String name) {
        return colorRepository.existsByName(name);
    }


   /**  * Updates an existing color identified by its UUID with the details provided in the ColorCreateDto.
     *
     * @param id       the UUID of the color to update
     * @param incoming the ColorCreateDto containing updated color details
     * @return the updated ColorDto
     * @throws IllegalArgumentException if the color with the specified ID is not found
     */
    @Transactional
    public ColorDto update(UUID id, ColorCreateDto incoming) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setName(incoming.name());
            existing.setHexCode(incoming.hexCode());
        }).map(ColorDto::fromEntity).orElseThrow(() -> new IllegalArgumentException("Color not found: " + id));
    }
    /* -----------------------------BUSINESS OPERATION -------------------------------- */

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
