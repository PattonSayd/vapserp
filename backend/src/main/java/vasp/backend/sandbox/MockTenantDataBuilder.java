package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import vasp.backend.dto.appsettings.AppSettingsCreateDto;
import vasp.backend.dto.organization.OrganizationCreateDto;
import vasp.backend.dto.organization.OrganizationDto;
import vasp.backend.enums.CostingMethodEnum;
import vasp.backend.service.organization.OrganizationService;
import vasp.backend.service.security.FlywayTenantService;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

/**
 * Service for creating mock tenant data for testing and development purposes.
 * This service handles the initialization of sample tenants with their schemas and admin users.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class MockTenantDataBuilder {

    private final FlywayTenantService flywayTenantService;
    private final OrganizationService organizationService;

    /**
     * Initializes only the Hetzner tenant schema (create/clean/migrate) without creating users or permissions.
     */
    public Map<String, Object> initializeHetznerTenantSchemaOnly() {
        String tenantName = "hetzner";
        Map<String, Object> result = new HashMap<>();

        log.info("Initializing Hetzner tenant SCHEMA ONLY...");

        Optional<OrganizationDto> existingTenant = organizationService.getOrganizationByName(tenantName);
        try {
            if (existingTenant.isPresent()) {
                result.put("tenantExists", true);
                flywayTenantService.cleanTenantSchema(tenantName);
                flywayTenantService.migrateTenantSchema(tenantName);
                result.put("schemaCleaned", true);
                result.put("migrationCompleted", true);
            } else {
                // Create organization (tenant + schema + migrations + admin user)
                var org = organizationService.createOrganization(createHetznerTenantRequest());
                result.put("tenantCreated", true);
                result.put("tenantId", org.id());
                result.put("migrationCompleted", true);
            }
            result.put("success", true);
        } catch (Exception e) {
            log.error("Schema-only init failed: {}", e.getMessage(), e);
            result.put("success", false);
            result.put("error", e.getMessage());
            throw e;
        }
        return result;
    }

    /**
     * Creates a tenant request for Hetzner with predefined values.
     *
     * @return OrganizationCreateDto
     */
    private OrganizationCreateDto createHetznerTenantRequest() {
        return new OrganizationCreateDto(
                "Hetzner Online GmbH",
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
    }
}