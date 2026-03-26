package vasp.backend.dto.customer.address;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.customer.Address;

import java.util.UUID;

public record AddressCreateStandaloneDto(
        @NotEmptyOrNull
        String address,
        UUID countryId,
        UUID cityId,
        UUID districtId,
        String street,
        String buildingNumber,
        String latitude,
        String longitude,
        String postalCode,
        UUID storeBranchId,
        @NotEmptyOrNull
        UUID customerId) {

    public static AddressCreateStandaloneDto fromEntity(Address current) {
        return new AddressCreateStandaloneDto(
                current.getAddress(),
                current.getCountry() != null ? current.getCountry().getId() : null,
                current.getCity() != null ? current.getCity().getId() : null,
                current.getDistrict() != null ? current.getDistrict().getId() : null,
                current.getStreet(),
                current.getBuildingNumber(),
                current.getLatitude(),
                current.getLongitude(),
                current.getPostalCode(),
                current.getStoreBranch() != null ? current.getStoreBranch().getId() : null,
                current.getCustomer() != null ? current.getCustomer().getId() : null
        );
    }

    public static Address toEntity(AddressCreateStandaloneDto patched) {
        Address address = new Address();
        address.setAddress(patched.address());
        address.setStreet(patched.street());
        address.setBuildingNumber(patched.buildingNumber());
        address.setLatitude(patched.latitude());
        address.setLongitude(patched.longitude());
        address.setPostalCode(patched.postalCode());
        return address;
    }
}
