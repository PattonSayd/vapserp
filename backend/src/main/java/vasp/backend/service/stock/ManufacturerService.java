package vasp.backend.service.stock;


import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.stock.manufacturer.ManufacturerDto;
import vasp.backend.entities.stock.Manufacturer;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.ManufacturerRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.Optional;
import java.util.UUID;

@Service
@Slf4j
public class ManufacturerService extends BaseService<Manufacturer, ManufacturerRepository> {

    private static final String businessOperation = ModuleItemEnum.MANUFACTURER_DEFINITION_CARD.name();

    public ManufacturerService(ManufacturerRepository repository,
                               PrivilegeService privilegeService,
                               FieldPermissionService fieldPermissionService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    /* ------------------------------- Read -------------------------------- */

    @Transactional(readOnly = true)
    public Page<ManufacturerDto> getAll(Specification<Manufacturer> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(ManufacturerDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<ManufacturerDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(ManufacturerDto::fromEntity);
    }

    @Transactional
    public void save(SingleStringRequestDTo dto) {

        if (checkName(dto.name())) {
            log.error("Manufacturer with name '{}' already exists", dto.name());
            throw new AlreadyExistsException("Manufacturer with name '" + dto.name() + "' already exists");
        }
        /// convert dto to entity
        Manufacturer manufacturer = ManufacturerDto.toEntity(dto.name());
        /// save entity
        saveWithCreatePrivilege(businessOperation, manufacturer);
    }

    /* ------------------------------- Actions -------------------------------- */
    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public void update(UUID id,SingleStringRequestDTo incoming) {
        // Find current entity
        Manufacturer current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Manufacturer not found: " + id));

        if (checkName(incoming.name())) {
            throw new AlreadyExistsException("Manufacturer with name '" + incoming.name() + "' already exists");
        }
        current.setName(incoming.name());
        repository.save(current);
    }

    /* ------------------------------- Helpers -------------------------------- */

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean checkName(String name) {
        return repository.existsByName(name);
    }
}
