package vasp.backend.service.settingsService;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.appsettings.AppSettingsCreateDto;
import vasp.backend.dto.appsettings.AppSettingsDto;
import vasp.backend.dto.appsettings.AppSettingsUpdateDto;
import vasp.backend.entities.AppSettings;
import vasp.backend.entities.Currency;
import vasp.backend.enums.CostingMethodEnum;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.AppSettingsRepository;
import vasp.backend.repositories.CurrencyRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import java.math.BigDecimal;
import java.util.Optional;
import java.util.UUID;

@Service
@Slf4j
public class AppSettingsService extends BaseService<AppSettings, AppSettingsRepository> {

    private static final String businessOperation = ModuleItemEnum.ORGANIZATION_PARAMETERS.name();

    private final CurrencyRepository currencyRepository;

    public AppSettingsService(
            AppSettingsRepository repository,
            PrivilegeService privilegeService,
            UserService userService,
            CurrencyRepository currencyRepository) {
        super(repository, privilegeService, userService);
        this.currencyRepository = currencyRepository;
    }

    /**
     * Get the app settings for the current tenant.
     * Each tenant should have only one settings record.
     */
    @Transactional(readOnly = true)
    public Optional<AppSettingsDto> getSettings() {
        return repository.findFirstByDeletedFalse()
                .map(AppSettingsDto::fromEntity);
    }

    /**
     * Create initial app settings for the tenant.
     * Should only be called once per tenant.
     */
    @Transactional
    public AppSettingsDto createSettings(AppSettingsCreateDto createDto) {
        log.info("Creating app settings with decimal places: {}", createDto.decimalPlaces());

        // Check if settings already exist
        Optional<AppSettings> exist = repository.findFirstByDeletedFalse();
        if (exist.isPresent()) {
            return AppSettingsDto.fromEntity(exist.get());
        }

        AppSettings settings = new AppSettings();
        settings.setDecimalPlaces(createDto.decimalPlaces());
        settings.setIndustry(createDto.industry());
        settings.setTax(createDto.tax());
        settings.setCountry(createDto.country());
        settings.setCity(createDto.city());
        settings.setRegion(createDto.region());
        settings.setAddress(createDto.address());
        settings.setBrandColor(createDto.brandColor());
        settings.setDateFormat(createDto.dateFormat());
        settings.setCostingMethod(createDto.costingMethod());

        if (createDto.defaultCurrencyId() != null) {
            Currency currency = currencyRepository.findById(createDto.defaultCurrencyId())
                    .orElseThrow(() -> new NotFoundException("Currency not found: " + createDto.defaultCurrencyId()));
            settings.setDefaultCurrency(currency);
        }

        AppSettings saved = saveWithCreatePrivilege(businessOperation, settings);
        log.info("App settings created with ID: {}", saved.getId());

        return AppSettingsDto.fromEntity(saved);
    }

    /**
     * Update app settings for the current tenant.
     */
    @Transactional
    public AppSettingsDto updateSettings(UUID id, AppSettingsUpdateDto updateDto) {
        log.info("Updating app settings: {}", id);

        AppSettings settings = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("App settings not found: " + id));

        // Update decimal places
        JsonNullableUtils.changeIfPresent(updateDto.decimalPlaces(), settings::setDecimalPlaces);
        JsonNullableUtils.changeIfPresent(updateDto.tax(), settings::setTax);
        JsonNullableUtils.changeIfPresent(updateDto.country(), settings::setCountry);
        JsonNullableUtils.changeIfPresent(updateDto.city(), settings::setCity);
        JsonNullableUtils.changeIfPresent(updateDto.region(), settings::setRegion);
        JsonNullableUtils.changeIfPresent(updateDto.address(), settings::setAddress);
        JsonNullableUtils.changeIfPresent(updateDto.brandColor(), settings::setBrandColor);
        JsonNullableUtils.changeIfPresent(updateDto.dateFormat(), settings::setDateFormat);
        JsonNullableUtils.changeIfPresent(updateDto.costingMethod(), settings::setCostingMethod);
        JsonNullableUtils.changeIfPresent(updateDto.industry(), settings::setIndustry);

        // Update default currency
        if (updateDto.defaultCurrencyId() != null) {
            if (updateDto.defaultCurrencyId().isPresent()) {
                UUID currencyId = updateDto.defaultCurrencyId().get();
                if (currencyId != null) {
                    Currency currency = currencyRepository.findById(currencyId)
                            .orElseThrow(() -> new NotFoundException("Currency not found: " + currencyId));
                    settings.setDefaultCurrency(currency);
                } else {
                    settings.setDefaultCurrency(null);
                }
            }
        }

        AppSettings saved = repository.save(settings);
        log.info("App settings updated: {}", saved.getId());

        return AppSettingsDto.fromEntity(saved);
    }

    /**
     * Get or create default settings if none exist.
     * Useful for ensuring settings always exist.
     */
    @Transactional
    public AppSettingsDto getOrCreateDefaultSettings() {
        return repository.findFirstByDeletedFalse()
                .map(AppSettingsDto::fromEntity)
                .orElseGet(() -> {
                    log.info("No settings found, creating default settings");
                    AppSettings settings = new AppSettings();
                    settings.setDecimalPlaces(2); // Default to 2 decimal places
                    settings.setIndustry("Nonprofit Organizations");
                    settings.setTax(BigDecimal.valueOf(18));
                    settings.setDateFormat("dd.MM.yyyy");
                    settings.setCostingMethod(CostingMethodEnum.FIFO);
                    AppSettings saved = repository.save(settings);
                    return AppSettingsDto.fromEntity(saved);
                });
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
