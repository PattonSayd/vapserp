package vasp.backend.service.stock;

import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.unit.UnitCreateDto;
import vasp.backend.dto.stock.unit.UnitDto;
import vasp.backend.dto.stock.unit.UnitUpdateDto;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.stock.unit.UnitRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
@Slf4j
public class UnitService extends BaseService<Unit, UnitRepository> {

    private static final String businessOperation = ModuleItemEnum.UNIT_DEFINITION_CARD.name();
    private final UnitRepository unitRepository;

    public UnitService(UnitRepository unitRepository,
                       PrivilegeService privilegeService,
                       UserService userService) {
        super(unitRepository, privilegeService, userService);
        this.unitRepository = unitRepository;
    }

    // ------------------------------- Read ----------------------------------

    @Transactional(readOnly = true)
    public Page<UnitDto> getAll(Specification<Unit> searchSpecification, Pageable pageable) {
        log.info("Units retrieval requested");
        return findAllSecuredPage(searchSpecification, pageable).map(UnitDto::fromEntity);
    }


    @Transactional(readOnly = true)
    public Optional<UnitDto> findDtoById(UUID id) {
        log.info("Units find by id: {}", id);
        return findByIdSecured(id, null).map(UnitDto::fromEntity);
    }

    // ------------------------------- Actions --------------------------------


    @Transactional
    public boolean delete(UUID id) {
        log.info("Unit: delete id: {}", id);
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public void save(UnitCreateDto dto) {
        Unit unit = new Unit();
        unit.setCode(dto.code());
        unit.setUnitType(dto.unitType());
        log.info("Unit: save : {}", dto);
        saveWithCreatePrivilege(businessOperation, unit);
    }

    @Transactional
    public void update(UUID id, UnitUpdateDto incoming) {
      // Find current entity
        Unit current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Unit not found: " + id));

        JsonNullableUtils.changeIfPresent(incoming.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(incoming.unitType(), current::setUnitType);
        //Save changes
        log.info("Unit: update id: {} , incoming: {}", id, incoming);
        saveWithCreatePrivilege(businessOperation, current);
    }

    // -----------------------------BUSINESS OPERATION --------------------------------

    public boolean existByCode(String code) {
        return unitRepository.existsByCode(code);
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
