package vasp.backend.dto.price;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.price.PriceTypeExpression;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;

import java.math.BigDecimal;
import java.util.UUID;

@JsonFilter("PRICE_LIST_DEFINITION_CARD")
public record PriceTypeExpressionDto(
        UUID id,
        NamedRef ctPriceType,
        PriceTypeExpressionOperatorEnum operatorEnum,
        BigDecimal value,
        AuditableDtoImpl auditable
) {

    public static PriceTypeExpressionDto fromEntity(PriceTypeExpression priceTypeExpression) {
        return new PriceTypeExpressionDto(
                priceTypeExpression.getId(),
                priceTypeExpression.getCtPriceType() != null ? new NamedRef(priceTypeExpression.getCtPriceType().getId(), priceTypeExpression.getCtPriceType().getName()) : null,
                priceTypeExpression.getOperator(),
                priceTypeExpression.getValue(),
                AuditableMapper.fromEntity(priceTypeExpression)
        );
    }

    public static PriceTypeExpression toEntity(PriceTypeExpressionDto priceTypeExpressionDto) {
        PriceTypeExpression priceTypeExpression = new PriceTypeExpression();
        priceTypeExpression.setId(priceTypeExpressionDto.id);
        priceTypeExpression.setOperator(priceTypeExpressionDto.operatorEnum);
        priceTypeExpression.setValue(priceTypeExpressionDto.value);
        return priceTypeExpression;
    }
}
