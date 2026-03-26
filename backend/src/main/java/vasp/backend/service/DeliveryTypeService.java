package vasp.backend.service;

import org.springframework.stereotype.Service;
import vasp.backend.dto.purchasing.delivery.DeliveryTypeCreateDto;
import vasp.backend.dto.purchasing.delivery.DeliveryTypeUpdateDto;
import vasp.backend.dto.purchasing.delivery.DeliveryTypeResponseDto;
import vasp.backend.entities.purchasing.DeliveryType;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.repositories.purchasing.DeliveryTypeRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class DeliveryTypeService extends BaseService<DeliveryType, DeliveryTypeRepository> {
    public DeliveryTypeService(DeliveryTypeRepository repository, PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    @Override
    protected String businessOperation() {
        return "DELIVERY_TYPE";
    }

    public void create(DeliveryTypeCreateDto dto) {

        if(repository.existsByName(dto.getDtyName())){
            throw new AlreadyExistsException("DeliveryType with the same name already exists");
        }

        DeliveryType entity = new DeliveryType();
        entity.setName(dto.getDtyName());
        entity.setDescription(dto.getDtyDescription());
        repository.save(entity);
    }

    public void update(UUID id, DeliveryTypeUpdateDto dto) {
        DeliveryType entity = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("DeliveryType not found"));
        JsonNullableUtils.changeIfPresent(dto.getDtyName(), entity::setName);
        JsonNullableUtils.changeIfPresent(dto.getDtyDescription(), entity::setDescription);
        repository.save(entity);
    }

    public DeliveryTypeResponseDto getById(UUID id) {
        DeliveryType entity = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("DeliveryType not found"));
        return DeliveryTypeResponseDto.toDto(entity);
    }

    public List<DeliveryTypeResponseDto> getAll() {
        return repository.findAll().stream()
                .map(DeliveryTypeResponseDto::toDto)
                .collect(Collectors.toList());
    }
}
