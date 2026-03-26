package vasp.backend.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import vasp.backend.dto.appsettings.AppSettingsCreateDto;
import vasp.backend.dto.organization.OrganizationCreateDto;
import vasp.backend.entities.Organization;
import vasp.backend.enums.CostingMethodEnum;
import vasp.backend.service.organization.OrganizationService;
import vasp.backend.service.security.FlywayTenantService;

import java.math.BigDecimal;
import java.util.List;

/**
 * Application runner that automatically runs migrations for all existing tenants on startup.
 * This ensures that all tenant schemas are up-to-date with the latest migrations.
 */
@Slf4j
@Component
@Order(1) // Run early in the startup process
@Profile("!test") // Don't run in test profile
public class TenantMigrationRunner implements ApplicationRunner {

    private final FlywayTenantService flywayTenantService;
    private final OrganizationService organizationService;

    public TenantMigrationRunner(FlywayTenantService flywayTenantService,
                                 OrganizationService organizationService) {
        this.flywayTenantService = flywayTenantService;
        this.organizationService = organizationService;
    }

    @Override
    public void run(ApplicationArguments args) {
        log.info("Starting automatic tenant migrations on application startup...");

        try {
            List<Organization> allTenants = organizationService.getAllOrganizations();

            if (allTenants.isEmpty()) {
                log.info("No tenants found. Creating default 'hetzner' organization...");

                OrganizationCreateDto defaultOrg = new OrganizationCreateDto(
                        "hetzner",  // Simple name for schema compatibility
                        "DE812871812",
                        "Industriestr. 25, 91710 Gunzenhausen, Germany",
                        "Cloud Infrastructure & Hosting",
                        "admin@hetzner.com",
                        "+49 9831 505-0",
                        "Hetzner Admin",
                        "admin123",
                        "+49 9831 505-1",
                        new AppSettingsCreateDto(
                                null,
                                2,
                                new BigDecimal("18"),
                                "Nonprofit Organizations",
                                CostingMethodEnum.FIFO,
                                "dd.MM.yyyy",
                                "Germany",
                                "Gunzenhausen",
                                "Weißenburg-Gunzenhausen",
                                "Industriestr. 25, 91710 Gunzenhausen, Germany",
                                "#d50c2d"
                        )
                );

                try {
                    organizationService.createOrganization(defaultOrg);
                    log.info("Default 'hetzner' organization created successfully");
                    allTenants = organizationService.getAllOrganizations();
                } catch (Exception e) {
                    log.error("Failed to create default organization: {}", e.getMessage(), e);
                    throw new RuntimeException("Failed to create default organization", e);
                }
            }

            log.info("Found {} tenant(s). Running migrations for each tenant schema...", allTenants.size());

            int successCount = 0;
            int failureCount = 0;

            for (Organization tenant : allTenants) {
                if (!tenant.isActive()) {
                    log.info("Skipping inactive tenant: {}", tenant.getName());
                    continue;
                }

                try {
                    log.info("Running migrations for tenant: {} (schema: {})", tenant.getName(), tenant.getSchemaName());
                    flywayTenantService.migrateTenantSchema(tenant.getSchemaName());
                    successCount++;
                    log.info("Successfully migrated tenant: {}", tenant.getName());

                } catch (Exception e) {
                    failureCount++;
                    log.error("Failed to migrate tenant '{}' (schema: '{}'): {}",
                            tenant.getName(), tenant.getSchemaName(), e.getMessage(), e);

                    // Continue with other tenants even if one fails
                }
            }

            log.info("Tenant migration summary: {} successful, {} failed out of {} active tenants",
                    successCount, failureCount, successCount + failureCount);

            if (failureCount > 0) {
                log.warn("Some tenant migrations failed. Please check the logs and fix the issues.");
            }

        } catch (Exception e) {
            log.error("Critical error during tenant migrations startup: {}", e.getMessage(), e);
            throw new RuntimeException("Failed to run tenant migrations on startup", e);
        }

        log.info("Automatic tenant migrations completed.");
    }
}