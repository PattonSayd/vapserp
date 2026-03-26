package vasp.backend.dto.price;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.price.PriceType;
import vasp.backend.enums.PriceCalculationType;

import java.time.Instant;
import java.util.UUID;

@JsonFilter("PRICE_LIST_DEFINITION_CARD")
public record PriceTypeDto(
        UUID id,
        String name,
        Instant expirationDate,
        boolean includeTax,
        PriceCalculationType calculationType,
        PriceTypeExpressionDto expression,
        AuditableDtoImpl auditable) {

    public static PriceTypeDto fromEntity(PriceType priceType) {
        return new PriceTypeDto(
                priceType.getId(),
                priceType.getName(),
                priceType.getExpirationDate(),
                priceType.isIncludeTax(),
                priceType.getCalculationType(),
                priceType.getExpression() != null ? PriceTypeExpressionDto.fromEntity(priceType.getExpression()) : null,
                AuditableMapper.fromEntity(priceType)
        );
    }

    public static PriceType toEntity(PriceTypeDto priceTypeDto) {
        PriceType priceType = new PriceType();
        priceType.setId(priceTypeDto.id);
        priceType.setName(priceTypeDto.name);
        priceType.setExpirationDate(priceTypeDto.expirationDate);
        priceType.setIncludeTax(priceTypeDto.includeTax);
        priceType.setCalculationType(priceTypeDto.calculationType);
        priceType.setExpression(PriceTypeExpressionDto.toEntity(priceTypeDto.expression));
        return priceType;
    }
}
