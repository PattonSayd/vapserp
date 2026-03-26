package vasp.backend.service.stock.serialNumbers;

import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.stock.serialNumber.SerialNumberBatchCreateDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberCreateDto;
import vasp.backend.dto.stock.serialNumber.SerialNumberDto;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.serialNumber.SerialNumber;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.repositories.movement.SerialNumberMovementRepository;
import vasp.backend.repositories.stock.serialNumber.SerialNumberRepository;
import vasp.backend.service.movement.serialNumber.SerialNumberMovementService;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class SerialNumberService extends BaseService<SerialNumber, SerialNumberRepository> {
    private static final String businessOperation = ModuleItemEnum.SERIAL_NUMBER_DEFINITION_CARD.name();
    private final EntityManager entityManager;
   private final SerialNumberMovementRepository serialNumberMovementRepository;

    public SerialNumberService(SerialNumberRepository repository,
                               PrivilegeService privilegeService,
                               UserService userService,
                               EntityManager entityManager,
                               SerialNumberMovementRepository serialNumberMovementRepository) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.serialNumberMovementRepository = serialNumberMovementRepository;
    }

    @Transactional(readOnly = true)
    public Page<SerialNumberDto> getAll(Specification<SerialNumber> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                .map(SerialNumberDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<SerialNumberDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(SerialNumberDto::fromEntity);
    }

    @Transactional
    public boolean delete(UUID id) {

        if(!repository.existsById(id)) {
            throw new ValidationException("Serial number not found: " + id);
        }

        if(serialNumberMovementRepository.existsBySerialNumber_Id(id)) {
            throw new ValidationException("Cannot delete serial number with existing movements: " + id);
        }

        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public SerialNumberDto save(SerialNumberCreateDto dto) {

        if (repository.existsBySerial(dto.serialNumber())) {
            throw new AlreadyExistsException("Serial number already exists: " + dto.serialNumber());
        }



        SerialNumber s = new SerialNumber();
        s.setSerial(dto.serialNumber());
        s.setStock(ref(Stock.class, dto.stockId()));

        var saved = saveWithCreatePrivilege(businessOperation, s);
        return SerialNumberDto.fromEntity(saved);
    }

    @Transactional
    public List<SerialNumberDto> saveList(SerialNumberBatchCreateDto dto) {
        List<SerialNumber> saved = new ArrayList<>();
        for (String serial : dto.serialNumbers()) {
            SerialNumber s = new SerialNumber();
            s.setSerial(serial);
            s.setStock(ref(Stock.class, dto.stockId()));

            saved.add(saveWithCreatePrivilege(businessOperation, s));
        }

        return saved.stream().map(SerialNumberDto::fromEntity).toList();
    }

    @Transactional
    public SerialNumberDto update(UUID id, SerialNumberCreateDto dto) {

        if(serialNumberMovementRepository.existsBySerialNumber_Id(id)) {
            throw new ValidationException("Cannot delete serial number with existing movements: " + id);
        }

        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setSerial(dto.serialNumber());
            existing.setStock(ref(Stock.class, dto.stockId()));
        }).map(SerialNumberDto::fromEntity).orElseThrow(() -> new IllegalArgumentException("Serial number not found: " + id));
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public List<SerialNumberDto> getSerialNumbersByStockId(UUID id) {
        return repository.findByStockId(id).stream().map(SerialNumberDto::fromEntity).toList();
    }

    public boolean existsBySerial(String s) {
        return repository.existsBySerial(s);
    }

    public List<SerialNumber> findBySerialIn(List<String> serialNumbers) {
        return repository.findBySerialIn(serialNumbers);
    }

    public Optional<SerialNumber> findBySerialNumberAndStockId(String serialNumber, UUID id) {
        return repository.findBySerialAndStockId(serialNumber, id);
    }
}
