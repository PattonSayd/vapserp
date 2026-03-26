package vasp.backend.service.purchasing;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.PatchSingleStringRequestDto;
import vasp.backend.dto.purchasing.customs.CustomsCreateDto;
import vasp.backend.dto.purchasing.customs.CustomsDto;
import vasp.backend.entities.importFiles.Customs;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.purchasing.CustomsRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;

@Service
public class CustomsService extends BaseService<Customs, CustomsRepository> {

    private static final String businessOperation = ModuleItemEnum.CUSTOMS_DEFINITION_CARD.name();

    public CustomsService(
            CustomsRepository repository,
            PrivilegeService privilegeService,
            UserService userService
    ) {
        super(repository, privilegeService, userService);
    }

    //-------------------------------Read ------------------------------------------------
    @Transactional(readOnly = true)
    public Page<CustomsDto> getAll(Specification<Customs> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(CustomsDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<CustomsDto> findDtoById(UUID id) {
        return findByIdSecured(id, null)
                .map(CustomsDto::fromEntity);
    }

    //-------------------------------Write ------------------------------------------------

    @Transactional
    public void save(CustomsCreateDto dto) {

        if(repository.existsByName(dto.name())){
            throw new NotFoundException("Custom with name '" + dto.name() + "' already exists.");
        }

        Customs entity = CustomsCreateDto.toEntity(dto);
        //save with privilege check
        saveWithCreatePrivilege(businessOperation, entity);
    }


    @Transactional
    public void update(UUID id, PatchSingleStringRequestDto patch) {

        Customs current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Customs not found: " + id));

        JsonNullableUtils.changeIfPresent(patch.name(), current::setName);
        //update with privilege check
        repository.save(current);
    }

    /*     ----------------------- Delete -------------------------------- */

     public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    /*     ----------------------- Extras -------------------------------- */

    public boolean existsById(UUID id) {
        return repository.existsById(id);
    }

    public boolean existsByName(String name) {
        return repository.existsByName(name);
    }


    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
