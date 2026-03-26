package vasp.backend.dto.tax;

import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.TaxTypeEnum;

import java.math.BigDecimal;
import java.util.UUID;

public record TaxDto(
        UUID id,
        String name,
        BigDecimal taxValue,
        TaxTypeEnum taxType
) {
    public static TaxDto fromEntity(Tax tax) {
        return new TaxDto(
                tax.getId(),
                tax.getName(),
                tax.getTaxValue(),
                tax.getTaxType()
        );
    }

    public static Tax toEntity(TaxDto dto) {
        Tax tax = new Tax();
        tax.setId(dto.id());
        tax.setName(dto.name());
        tax.setTaxValue(dto.taxValue());
        tax.setTaxType(dto.taxType());
        return tax;
    }
}
