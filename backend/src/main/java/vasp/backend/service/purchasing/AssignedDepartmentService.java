package vasp.backend.service.purchasing;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.purchasing.assignedDepartment.AssignedDepartmentCreateDto;
import vasp.backend.dto.purchasing.assignedDepartment.AssignedDepartmentDto;
import vasp.backend.dto.purchasing.assignedDepartment.AssignedDepartmentUpdateDto;
import vasp.backend.entities.purchasing.AssignedDepartment;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.AssignedDepartmentRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class AssignedDepartmentService extends BaseService<AssignedDepartment, AssignedDepartmentRepository> {

    private static final String businessOperation = "";

    public AssignedDepartmentService(
            AssignedDepartmentRepository repository,
            PrivilegeService privilegeService,
            UserService userService
    ) {
        super(repository, privilegeService, userService);
    }

    @Transactional(readOnly = true)
    public Page<AssignedDepartmentDto> getAll(Specification<AssignedDepartment> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(AssignedDepartmentDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<AssignedDepartmentDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(AssignedDepartmentDto::fromEntity);
    }

    public boolean existsByCode(String code) {
        return repository.existsByCode(code);
    }

    @Transactional
    public CardResponseDto save(AssignedDepartmentCreateDto dto) {
        AssignedDepartment entity = AssignedDepartmentCreateDto.toEntity(dto);
        AssignedDepartment saved = saveWithCreatePrivilege(businessOperation, entity);
        return new CardResponseDto(
                saved.getId(),
                saved.getCode()
        );
    }

    @Transactional
    public void update(UUID id, AssignedDepartmentUpdateDto patch) {
        AssignedDepartment current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("AssignedDepartment not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);

        repository.save(current);
    }

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }


    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID id) {
        return repository.existsById(id);
    }
}
