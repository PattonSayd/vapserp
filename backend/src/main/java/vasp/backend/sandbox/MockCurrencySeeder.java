package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import vasp.backend.entities.Currency;
import vasp.backend.repositories.CurrencyRepository;

import java.math.BigDecimal;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockCurrencySeeder {
    private final CurrencyRepository currencyRepository;

    public void seedCurrencies() {
        try {
            if (currencyRepository.count() < 2) {
                Currency usd = new Currency();
                usd.setCode("USD");
                usd.setName("US Dollar");
                usd.setSymbol("$");
                usd.setExchangeRateToBase(BigDecimal.valueOf(1.0)); // Assuming USD

                Currency eur = new Currency();
                eur.setCode("EUR");
                eur.setName("Euro");
                eur.setSymbol("€");
                eur.setExchangeRateToBase(BigDecimal.valueOf(0.85)); // Example rate

                Currency tryCur = new Currency();
                tryCur.setCode("TRY");
                tryCur.setName("Turkish Lira");
                tryCur.setSymbol("₺");
                tryCur.setExchangeRateToBase(BigDecimal.valueOf(27.0)); // Example rate

                Currency gbp = new Currency();
                gbp.setCode("GBP");
                gbp.setName("British Pound");
                gbp.setSymbol("£");
                gbp.setExchangeRateToBase(BigDecimal.valueOf(0.75)); // Example rate

                currencyRepository.saveAll(List.of(usd, eur, tryCur, gbp));

                log.info("Default currencies seeded successfully.");
            }
        } catch (Exception e) {
            log.error("Error seeding default currencies: {}", e.getMessage());
        }
    }
}
