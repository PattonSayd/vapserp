package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.price.PriceTypeExpression;
import vasp.backend.enums.PriceCalculationType;
import vasp.backend.enums.PriceTypeExpressionOperatorEnum;
import vasp.backend.repositories.price.PriceTypeRepository;

import java.math.BigDecimal;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockPriceTypeSeeder {
    private final PriceTypeRepository priceTypeRepository;


    public void seedPrices() {
        try {
            if (priceTypeRepository.count() < 2) {
                PriceType retail = new PriceType();
                retail.setName("Retail");
                retail.setIncludeTax(true);
                retail.setExpirationDate(null);
                retail.setCalculationType(PriceCalculationType.MANUAL);
                retail.setExpression(null);

                PriceType wholesale = new PriceType();
                wholesale.setName("Wholesale");
                wholesale.setIncludeTax(false);
                wholesale.setExpirationDate(null);
                wholesale.setCalculationType(PriceCalculationType.MANUAL);
                wholesale.setExpression(null);

                PriceType special = new PriceType();
                special.setName("Special 10% Off");
                special.setIncludeTax(false);
                special.setExpirationDate(null);
                special.setCalculationType(PriceCalculationType.MANUAL);

                PriceTypeExpression expr = new PriceTypeExpression();
                expr.setCtPriceType(retail);
                expr.setOperator(PriceTypeExpressionOperatorEnum.MULTIPLICATION);
                expr.setValue(BigDecimal.valueOf(0.90)); // Example: 10% discount
                special.setExpression(expr);

                priceTypeRepository.saveAll(List.of(retail, wholesale, special));

                log.info("Seeded default Price Types: Retail, Wholesale, Special 10% Off");
            }
        } catch (Exception e) {
            log.error("Error seeding mock prices: {}", e.getMessage());
        }
    }
}
