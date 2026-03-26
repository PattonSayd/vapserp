package vasp.backend.dto.customer.customer;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.area.AreaDto;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.currency.CurrencyDto;
import vasp.backend.dto.customer.AdditionalDetailDto;
import vasp.backend.dto.customer.address.AddressDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchDto;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;
import vasp.backend.dto.customer.customerSubGroup.CustomerSubGroupDto;
import vasp.backend.dto.employee.EmployeeDto;
import vasp.backend.dto.price.PriceTypeDto;
import vasp.backend.dto.tax.TaxDto;
import vasp.backend.entities.customer.Customer;
import vasp.backend.enums.customer.BusinessType;
import vasp.backend.enums.customer.PartyType;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@JsonFilter("CUSTOMER_DEFINITION_CARD")
public record CustomerDto(UUID id,
                          String code,
                          String name,
                          String tin,
                          Integer partyType,
                          Integer businessType,
                          CurrencyDto currency,
                          boolean chainOfStores,
                          List<StoreBranchDto> branches,
                          EmployeeDto representative,
                          CustomerMainGroupDto mainGroup,
                          CustomerSubGroupDto subGroup,
                          AreaDto region,
                          PriceTypeDto priceType,
                          TaxDto omvTaxType,
                          List<AddressDto> addresses,
                          List<AdditionalDetailDto> additionalDetails,
                          AuditableDtoImpl auditable
) {

    public static CustomerDto fromEntity(Customer entity) {
        return new CustomerDto(
                entity.getId(),
                entity.getCode(),
                entity.getName(),
                entity.getTin(),
                entity.getPartyType().getNumVal(),
                entity.getBusinessType().getNumVal(),
                entity.getCurrency() != null ? CurrencyDto.fromEntity(entity.getCurrency()) : null,
                entity.isChainOfStores(),
                entity.getBranches() != null ? entity.getBranches().stream().map(StoreBranchDto::fromEntity).toList() : List.of(),
                entity.getRepresentative() != null ? EmployeeDto.fromEntity(entity.getRepresentative()) : null,
                entity.getMainGroup() != null ? CustomerMainGroupDto.fromEntity(entity.getMainGroup()) : null,
                entity.getSubGroup() != null ? CustomerSubGroupDto.fromEntity(entity.getSubGroup()) : null,
                entity.getRegion() != null ? AreaDto.fromEntity(entity.getRegion()) : null,
                entity.getPriceType() != null ? PriceTypeDto.fromEntity(entity.getPriceType()) : null,
                entity.getOmvTaxType() != null ? TaxDto.fromEntity(entity.getOmvTaxType()) : null,
                entity.getAddresses() != null ? entity.getAddresses().stream().map(AddressDto::fromEntity).toList() : new ArrayList<>(),
                entity.getAdditionalDetails() != null ? entity.getAdditionalDetails().stream().map(AdditionalDetailDto::fromEntity).toList() : List.of(),
                AuditableMapper.fromEntity(entity)
        );
    }

    public static Customer toEntity(CustomerDto dto) {
        Customer customer = new Customer();
        customer.setId(dto.id);
        customer.setCode(dto.code);
        customer.setName(dto.name);
        customer.setTin(dto.tin);
        customer.setPartyType(PartyType.fromNumVal(dto.partyType));
        customer.setBusinessType(BusinessType.fromNumVal(dto.businessType));
        customer.setChainOfStores(dto.chainOfStores);
        return customer;
    }
}
