package vasp.backend.service.purchasing;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.CardResponseDto;
import vasp.backend.dto.purchasing.fixedAssetsMainGroup.FixedAssetsMainGroupCreateDto;
import vasp.backend.dto.purchasing.fixedAssetsMainGroup.FixedAssetsMainGroupDto;
import vasp.backend.dto.purchasing.fixedAssetsMainGroup.FixedAssetsMainGroupUpdateDto;
import vasp.backend.entities.purchasing.FixedAssetsMainGroup;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.FixedAssetsMainGroupRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class FixedAssetsMainGroupService extends BaseService<FixedAssetsMainGroup, FixedAssetsMainGroupRepository> {

    private static final String businessOperation = "";

    public FixedAssetsMainGroupService(
            FixedAssetsMainGroupRepository repository,
            PrivilegeService privilegeService,
            UserService userService
    ) {
        super(repository, privilegeService, userService);
    }

    @Transactional(readOnly = true)
    public Page<FixedAssetsMainGroupDto> getAll(Specification<FixedAssetsMainGroup> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(FixedAssetsMainGroupDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<FixedAssetsMainGroupDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(FixedAssetsMainGroupDto::fromEntity);
    }

    @Transactional
    public CardResponseDto save(FixedAssetsMainGroupCreateDto dto) {
        FixedAssetsMainGroup entity = FixedAssetsMainGroupCreateDto.toEntity(dto);
        FixedAssetsMainGroup saved = saveWithCreatePrivilege(businessOperation, entity);
        return new CardResponseDto(
                saved.getId(),
                saved.getName()
        );
    }

    @Transactional
    public void update(UUID id, FixedAssetsMainGroupUpdateDto patch) {
        FixedAssetsMainGroup current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("FixedAssetsMainGroup not found: " + id));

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

    public boolean existsByName(String name) {
        return repository.existsByName(name);
    }
}
