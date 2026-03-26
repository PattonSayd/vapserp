package vasp.backend.service.purchasing;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.purchasing.reason.ClosingReasonCreateDto;
import vasp.backend.dto.purchasing.reason.ClosingReasonUpdateDto;
import vasp.backend.dto.purchasing.reason.ClosingReasonResponseDto;
import vasp.backend.entities.purchasing.ClosingReason;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.ClosingReasonRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.UUID;

@Service
public class ClosingReasonService extends BaseService<ClosingReason,ClosingReasonRepository> {

     private final ClosingReasonRepository closingReasonRepository;
       private static final String businessOperation = "CLOSING_REASON_DEFINITION_CARD";

    public ClosingReasonService(ClosingReasonRepository repository, PrivilegeService privilegeService, UserService userService, ClosingReasonRepository closingReasonRepository) {
        super(repository, privilegeService, userService);
        this.closingReasonRepository = closingReasonRepository;
    }

    @Transactional
    public void create(ClosingReasonCreateDto dto) {

        repository.findByName(dto.name()).ifPresent(existing -> {
            throw new AlreadyExistsException("Closing Reason with the same name already exists");
        });

        ClosingReason entity = new ClosingReason();

        entity.setName(dto.name());
        entity.setDescription(dto.description());

        saveWithCreatePrivilege(businessOperation,entity);
    }

    @Transactional
    public void  update(UUID id, ClosingReasonUpdateDto dto) {
        ClosingReason entity = closingReasonRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("ClosingReason not found"));

        JsonNullableUtils.changeIfPresent(dto.name(), entity::setName);
        JsonNullableUtils.changeIfPresent(dto.clsDescription(), entity::setDescription);

        closingReasonRepository.save(entity);
    }

    @Transactional(readOnly = true)
    public ClosingReasonResponseDto getById(UUID id) {
        ClosingReason entity = closingReasonRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("ClosingReason not found"));
        return ClosingReasonResponseDto. toDto(entity);
    }

    @Transactional(readOnly = true)
    public Page<ClosingReasonResponseDto> getAll(Specification<ClosingReason> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(ClosingReasonResponseDto::toDto);
    }

    @Transactional
    public void delete(UUID id) {
        deleteWithPrivilege(businessOperation(), id);
    }

    @Override
    protected String businessOperation() {
        return "CLOSING_REASON_DEFINITION_CARD";
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}

