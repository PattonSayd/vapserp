package vasp.backend.repositories.price;

import jakarta.validation.constraints.NotNull;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.price.PriceTypeExpression;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;
import vasp.backend.repositories.security.BaseRepository;

import java.util.UUID;

@Repository
public interface PriceTypeExpressionRepository extends BaseRepository<PriceTypeExpression> {
    boolean existsByCtPriceTypeIdAndOperator(@NotNull UUID uuid, @NotNull PriceTypeExpressionOperatorEnum priceTypeExpressionOperatorEnum);
}
