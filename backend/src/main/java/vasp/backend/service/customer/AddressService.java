package vasp.backend.service.customer;

import jakarta.persistence.EntityManager;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.customer.address.AddressCreateStandaloneDto;
import vasp.backend.dto.customer.address.AddressDto;
import vasp.backend.dto.customer.address.AddressUpdateDto;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Address;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.customer.AddressRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;


@Service
public class AddressService extends BaseService<Address, AddressRepository> {
    private static final String businessOperation = ModuleItemEnum.ADDRESS_DEFINITION_CARD.name();

    private final EntityManager entityManager;

    public AddressService(
            AddressRepository repository,
            PrivilegeService privilegeService,
            UserService userService, EntityManager entityManager) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<AddressDto> getAll(Specification<Address> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(AddressDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<AddressDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return findByIdSecured(id, null).map(AddressDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional(readOnly = true)
    public Integer getNextAddressNoByCustomerId(UUID id) {
        return repository.getNextAddressNoByCustomerId(id);
    }

    @Transactional
    public AddressDto save(AddressCreateStandaloneDto incoming) {
        Address address = new Address();
        address.setAddress(incoming.address());

        int nextNumber = getNextAddressNoByCustomerId(incoming.customerId());
        address.setAddressNo(nextNumber);

        if (incoming.countryId() != null) {
            address.setCountry(ref(Area.class, incoming.countryId()));
        }
        if (incoming.cityId() != null) {
            address.setCity(ref(Area.class, incoming.cityId()));
        }

        if (incoming.districtId() != null) {
            address.setDistrict(ref(Area.class, incoming.districtId()));
        }

        address.setStreet(incoming.street());
        address.setBuildingNumber(incoming.buildingNumber());
        address.setLatitude(incoming.latitude());
        address.setLongitude(incoming.longitude());
        address.setPostalCode(incoming.postalCode());

        if (incoming.storeBranchId() != null) {
            address.setStoreBranch(ref(StoreBranch.class, incoming.storeBranchId()));
        }

        if (incoming.customerId() != null) {
            address.setCustomer(ref(Customer.class, incoming.customerId()));
        } else {
            throw new GeneralValidationException("Customer cannot be null");
        }

        var saved = saveWithCreatePrivilege(businessOperation, address);
        return AddressDto.fromEntity(saved);
    }

    @Transactional
    public void update(UUID id, AddressUpdateDto patch) {

        Address current = repository.findById(id).orElseThrow(() -> new NotFoundException("Address not found: " + id));
        // 🔤 Basic fields
        JsonNullableUtils.changeIfPresent(patch.addressNo(), current::setAddressNo);
        JsonNullableUtils.changeIfPresent(patch.address(), current::setAddress);
        JsonNullableUtils.changeIfPresent(patch.street(), current::setStreet);
        JsonNullableUtils.changeIfPresent(patch.buildingNumber(), current::setBuildingNumber);
        JsonNullableUtils.changeIfPresent(patch.latitude(), current::setLatitude);
        JsonNullableUtils.changeIfPresent(patch.longitude(), current::setLongitude);
        JsonNullableUtils.changeIfPresent(patch.postalCode(), current::setPostalCode);
        // 🔗 Entity references
        applyReferenceIfPresent(patch.countryId(), Area.class, current::setCountry);
        applyReferenceIfPresent(patch.cityId(), Area.class, current::setCity);
        applyReferenceIfPresent(patch.districtId(), Area.class, current::setDistrict);
        applyReferenceIfPresent(patch.customerId(), Customer.class, current::setCustomer);
        applyReferenceIfPresent(patch.storeBranchId(), StoreBranch.class, current::setStoreBranch);

        repository.save(current);
    }

    private <T, E> void applyReferenceIfPresent(JsonNullable<T> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

}
