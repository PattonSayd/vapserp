package vasp.backend.service.purchasing;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.purchasing.fixedAsset.FixedAssetCreateDto;
import vasp.backend.dto.purchasing.fixedAsset.FixedAssetDto;
import vasp.backend.dto.purchasing.fixedAsset.FixedAssetUpdateDto;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.purchasing.*;
import vasp.backend.entities.stock.Unit;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.FixedAssetRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class FixedAssetService extends BaseService<FixedAsset, FixedAssetRepository> {

    private static final String businessOperation = "";

    private final EntityManager entityManager;

    public FixedAssetService(
            FixedAssetRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            EntityManager entityManager
    ) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    @Transactional(readOnly = true)
    public Page<FixedAssetDto> getAll(Specification<FixedAsset> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(FixedAssetDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<FixedAssetDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(FixedAssetDto::fromEntity);
    }

    @Transactional
    public CardResponseDto save(FixedAssetCreateDto dto) {
        FixedAsset entity = FixedAssetCreateDto.toEntity(
                dto,
                ref(Unit.class, dto.unitId()),
                ref(AssignedDepartment.class, dto.assignedDepartmentId()),
                ref(Employee.class, dto.assignedEmployeeId()),
                ref(FixedAssetsMainGroup.class, dto.mainGroupId()),
                ref(FixedAssetsSubGroup.class, dto.subGroupId()),
                ref(FixedAssetsAccountingGroup.class, dto.accountingGroupId())
        );

        FixedAsset saved = saveWithCreatePrivilege(businessOperation, entity);
        return new CardResponseDto(
                saved.getId(),
                saved.getCode()
        );
    }

    @Transactional
    public void update(UUID id, FixedAssetUpdateDto patch) {
        FixedAsset current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("FixedAsset not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        JsonNullableUtils.changeIfPresent(patch.description(), current::setDescription);
        JsonNullableUtils.changeIfPresent(patch.depreciationRate(), current::setDepreciationRate);

        JsonNullableUtils.changeIfPresent(patch.unitId(), val -> current.setUnit(ref(Unit.class, val)));
        JsonNullableUtils.changeIfPresent(patch.assignedDepartmentId(), val -> current.setAssignedDepartment(ref(AssignedDepartment.class, val)));
        JsonNullableUtils.changeIfPresent(patch.assignedEmployeeId(), val -> current.setAssignedEmployee(ref(Employee.class, val)));
        JsonNullableUtils.changeIfPresent(patch.mainGroupId(), val -> current.setMainGroup(ref(FixedAssetsMainGroup.class, val)));
        JsonNullableUtils.changeIfPresent(patch.subGroupId(), val -> current.setSubGroup(ref(FixedAssetsSubGroup.class, val)));
        JsonNullableUtils.changeIfPresent(patch.accountingGroupId(), val -> current.setAccountingGroup(ref(FixedAssetsAccountingGroup.class, val)));

        repository.save(current);
    }

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID id) {
        return repository.existsById(id);
    }

    public boolean existsByCode(String code) {
        return repository.existsByCode(code);
    }
}
