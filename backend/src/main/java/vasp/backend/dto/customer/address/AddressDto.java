package vasp.backend.dto.customer.address;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Address;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;

import java.util.UUID;

@JsonFilter("ADDRESS_DEFINITION_CARD")
public record AddressDto(UUID id,
                         Integer addressNo,
                         @NotEmptyOrNull
                         String address,
                         NamedRef country,
                         NamedRef city,
                         NamedRef district,
                         @NotEmptyOrNull
                         String street,
                         String buildingNumber,
                         String latitude,
                         String longitude,
                         String postalCode,
                         NamedRef customer,
                         NamedRef storeBranch,
                         AuditableDtoImpl auditable) {

    public static AddressDto fromEntity(Address entity) {
        return new AddressDto(
                entity.getId(),
                entity.getAddressNo(),
                entity.getAddress(),
                entity.getCountry() != null ? new NamedRef(entity.getCountry().getId(), entity.getCountry().getName()) : null,
                entity.getCity() != null ? new NamedRef(entity.getCity().getId(), entity.getCity().getName()) : null,
                entity.getDistrict() != null ? new NamedRef(entity.getDistrict().getId(), entity.getDistrict().getName()) : null,
                entity.getStreet(),
                entity.getBuildingNumber(),
                entity.getLatitude(),
                entity.getLongitude(),
                entity.getPostalCode(),
                entity.getCustomer() != null ? new NamedRef(entity.getCustomer().getId(), entity.getCustomer().getName()) : null,
                entity.getStoreBranch() != null ? new NamedRef(entity.getStoreBranch().getId(), entity.getStoreBranch().getName()) : null,
                AuditableMapper.fromEntity(entity)
        );
    }

    public static Address toEntity(AddressDto addressDto, Area country, Area city, Area district, Customer customer, StoreBranch storeBranch, Integer nextAddressNo) {
        Address address = new Address();
        address.setId(addressDto.id());
        address.setAddressNo(nextAddressNo);
        address.setAddress(addressDto.address());
        address.setCountry(country);
        address.setCity(city);
        address.setDistrict(district);
        address.setStreet(addressDto.street());
        address.setBuildingNumber(addressDto.buildingNumber());
        address.setLatitude(addressDto.latitude());
        address.setLongitude(addressDto.longitude());
        address.setPostalCode(addressDto.postalCode());
        address.setCustomer(customer);
        address.setStoreBranch(storeBranch);
        return address;
    }

}
