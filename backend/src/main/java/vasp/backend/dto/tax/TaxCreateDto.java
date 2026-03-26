package vasp.backend.dto.tax;

import io.swagger.v3.oas.annotations.media.Schema;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.TaxTypeEnum;

import java.math.BigDecimal;


public record TaxCreateDto(
        @NotEmptyOrNull String name,
        BigDecimal taxValue,
        @Schema(allowableValues = {"0 VAT", "1 EXCISE", "2 WITHHOLDING_TAX (OMV)"})
        TaxTypeEnum taxType
) {
    public static TaxCreateDto fromEntity(Tax tax) {

        return new TaxCreateDto(
                tax.getName(),
                tax.getTaxValue(),
                tax.getTaxType()
        );
    }

    public static Tax toEntity(TaxCreateDto dto) {
        Tax tax = new Tax();
        tax.setName(dto.name());
        tax.setTaxValue(dto.taxValue());
        tax.setTaxType(dto.taxType());
        return tax;
    }
}
