package vasp.backend.dto.customer.address;

import jakarta.validation.constraints.Size;
import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Address;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;

import java.util.UUID;

public record AddressCreateDto(
        @NotZeroPositiveNumber
        Integer addressNo,
        @NotEmptyOrNull
        @Size( max = 100)
        String address,
        UUID countryId,
        UUID cityId,
        UUID districtId,
        @NotEmptyOrNull
        @Size( max = 100)
        String street,
        @Size(max = 20)
        String buildingNumber,
        @Size(max = 20)
        String latitude,
        @Size(max = 20)
        String longitude,
        @Size(max = 10)
        String postalCode,
        UUID storeBranchId) {
    public static Address toEntity(AddressCreateDto addr, Area country, Area city, Area district, Customer customer, StoreBranch storeBranch, Integer nextAddressNo) {
        Address entity = new Address();
        entity.setAddressNo(nextAddressNo);
        entity.setAddress(addr.address());
        entity.setCountry(country);
        entity.setCity(city);
        entity.setDistrict(district);
        entity.setStreet(addr.street());
        entity.setBuildingNumber(addr.buildingNumber());
        entity.setLatitude(addr.latitude());
        entity.setLongitude(addr.longitude());
        entity.setPostalCode(addr.postalCode());
        entity.setCustomer(customer);
        entity.setStoreBranch(storeBranch);
        return entity;
    }
}
