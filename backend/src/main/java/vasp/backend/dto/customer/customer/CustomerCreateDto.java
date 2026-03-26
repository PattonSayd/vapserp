package vasp.backend.dto.customer.customer;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.customer.AdditionalDetailCreateDto;
import vasp.backend.dto.customer.address.AddressCreateDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchCreateDto;
import vasp.backend.entities.customer.Customer;
import vasp.backend.enums.customer.BusinessType;
import vasp.backend.enums.customer.PartyType;

import java.util.List;
import java.util.UUID;

public record CustomerCreateDto(
        @NotEmptyOrNull
        @Size(max = 20)
        String code,
        @NotEmptyOrNull
        @Size(max = 150)
        String name,
        @Size(max = 20)
        String tin,
        @NotNull
        Integer partyType,
        @NotNull
        Integer businessType,
        @NotNull
        UUID currencyId,
        @NotNull
        boolean chainOfStores,
        List<StoreBranchCreateDto> branches,
        UUID representativeId,
        UUID mainGroupId,
        UUID subGroupId,
        UUID regionId,
        UUID priceTypeId,
        UUID omvTaxTypeId,
        List<AddressCreateDto> addresses,
        List<AdditionalDetailCreateDto> additionalDetails
) {

    public static Customer toEntity(CustomerCreateDto dto) {
        Customer entity = new Customer();
        entity.setCode(dto.code());
        entity.setName(dto.name());
        entity.setTin(dto.tin());
        entity.setPartyType(PartyType.fromNumVal(dto.partyType()));
        entity.setBusinessType(BusinessType.fromNumVal(dto.businessType()));
        entity.setChainOfStores(dto.chainOfStores());
        return entity;
    }
}
