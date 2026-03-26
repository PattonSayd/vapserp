package vasp.backend.dto.customer.customer;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.customer.Customer;

import java.util.UUID;

public record CustomerListDto(UUID id,
                              String code,
                              String name,
                              String tin,
                              Integer partyType,
                              Integer businessType,
                              NamedRef currency,
                              boolean chainOfStores,
                              NamedRef representative,
                              NamedRef mainGroup,
                              NamedRef subGroup,
                              NamedRef region,
                              NamedRef priceType,
                              NamedRef omvTaxType
) {

    public static CustomerListDto fromEntity(Customer entity) {
        return new CustomerListDto(
                entity.getId(),
                entity.getCode(),
                entity.getName(),
                entity.getTin(),
                entity.getPartyType().getNumVal(),
                entity.getBusinessType().getNumVal(),
                entity.getCurrency() != null ? new NamedRef(entity.getCurrency().getId(), entity.getCurrency().getName()) : null,
                entity.isChainOfStores(),
                entity.getRepresentative() != null ? new NamedRef(entity.getRepresentative().getId(), entity.getRepresentative().getName()) : null,
                entity.getMainGroup() != null ? new NamedRef(entity.getMainGroup().getId(), entity.getMainGroup().getName()) : null,
                entity.getSubGroup() != null ? new NamedRef(entity.getSubGroup().getId(), entity.getSubGroup().getName()) : null,
                entity.getRegion() != null ? new NamedRef(entity.getRegion().getId(), entity.getRegion().getName()) : null,
                entity.getPriceType() != null ? new NamedRef(entity.getPriceType().getId(), entity.getPriceType().getName()) : null,
                entity.getOmvTaxType() != null ? new NamedRef(entity.getOmvTaxType().getId(), entity.getOmvTaxType().getName()) : null
        );
    }
}
