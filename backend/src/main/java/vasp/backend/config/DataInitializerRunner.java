package vasp.backend.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.core.annotation.Order;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import vasp.backend.repositories.security.UserRepository;
import vasp.backend.sandbox.*;

import java.util.List;

@Slf4j
@Component
@Order(2) // Run early in the startup process
@Profile("!test")
public class DataInitializerRunner implements ApplicationRunner {


    private final MockModuleDataSeeder mockModuleDataSeeder;
    private final MockUserDataSeeder mockUserDataSeeder;
    private final MockStockDataSeeder mockStockDataSeeder;
    private final MockCustomerDataSeeder mockCustomerDataSeeder;
    private final UserRepository userRepository;
    private final MockAdditionalDetailKeySeeder mockAdditionalDetailKeySeeder;
    private final MockResponsibilityCenterSeeder mockResponsibilityCenterSeeder;
    private final MockProjectSeeder mockProjectSeeder;
    private final MockExpenseSeeder mockExpenseSeeder;
    private final MockCurrencySeeder mockCurrencySeeder;
    private final MockEmployeeSeeder mockEmployeeSeeder;
    private final MockPriceTypeSeeder mockPriceTypeSeeder;
    private final MockWarehouseDataSeeder mockWarehouseDataSeeder;
    private final MockFixedAssetSeeder mockFixedAssetSeeder;
    private final MockImportDocumentSeeder mockImportDocumentSeeder;

    public DataInitializerRunner(MockModuleDataSeeder mockModuleDataSeeder,
                                 MockUserDataSeeder mockUserDataSeeder,
                                 MockStockDataSeeder mockStockDataSeeder, MockCustomerDataSeeder mockCustomerDataSeeder,
                                 UserRepository userRepository, MockAdditionalDetailKeySeeder mockAdditionalDetailKeySeeder, MockResponsibilityCenterSeeder mockResponsibilityCenterSeeder, MockProjectSeeder mockProjectSeeder, MockExpenseSeeder mockExpenseSeeder, MockCurrencySeeder mockCurrencySeeder, MockEmployeeSeeder mockEmployeeSeeder, MockPriceTypeSeeder mockPriceTypeSeeder, MockWarehouseDataSeeder mockWarehouseDataSeeder, MockFixedAssetSeeder mockFixedAssetSeeder, MockImportDocumentSeeder mockImportDocumentSeeder) {
        this.mockModuleDataSeeder = mockModuleDataSeeder;
        this.mockUserDataSeeder = mockUserDataSeeder;
        this.mockStockDataSeeder = mockStockDataSeeder;
        this.mockCustomerDataSeeder = mockCustomerDataSeeder;
        this.userRepository = userRepository;
        this.mockAdditionalDetailKeySeeder = mockAdditionalDetailKeySeeder;
        this.mockResponsibilityCenterSeeder = mockResponsibilityCenterSeeder;
        this.mockProjectSeeder = mockProjectSeeder;
        this.mockExpenseSeeder = mockExpenseSeeder;
        this.mockCurrencySeeder = mockCurrencySeeder;
        this.mockEmployeeSeeder = mockEmployeeSeeder;
        this.mockPriceTypeSeeder = mockPriceTypeSeeder;
        this.mockWarehouseDataSeeder = mockWarehouseDataSeeder;
        this.mockFixedAssetSeeder = mockFixedAssetSeeder;
        this.mockImportDocumentSeeder = mockImportDocumentSeeder;
    }

    @Override
    public void run(ApplicationArguments args) throws Exception {
        log.info("Starting data initialization on application startup...");

        String schema = "hetzner";
        TenantContext.setCurrentTenant(schema);

        try {
            mockModuleDataSeeder.seedDefaultModules();
            mockUserDataSeeder.initializeDefaultPermissionsForExistingUsers();

            // SecurityContext required for JPA auditing(similar code is in jwt do filter)
            userRepository.findByUsername("admin").ifPresent(admin -> {
                var authorities = List.of(
                        new SimpleGrantedAuthority("ROLE_" + admin.getRole().getName()),
                        new SimpleGrantedAuthority("USER_" + admin.getId()),
                        new SimpleGrantedAuthority("ROLE_ID_" + admin.getRole().getId())
                );
                var auth = new UsernamePasswordAuthenticationToken(admin.getUsername(), null, authorities);
                SecurityContextHolder.getContext().setAuthentication(auth);
            });

            mockStockDataSeeder.seedSimpleStockData(20);
            mockCustomerDataSeeder.seedSimpleCustomerData(10);
            mockAdditionalDetailKeySeeder.seedSimpleData();
            mockResponsibilityCenterSeeder.seedDefaultResponsibilityCenters();
            mockProjectSeeder.seedDefaultProjects();
            mockExpenseSeeder.seedSimpleData();
            mockCurrencySeeder.seedCurrencies();
            mockEmployeeSeeder.seedMockEmployees();
            mockPriceTypeSeeder.seedPrices();
            mockWarehouseDataSeeder.seedWarehouses();
            mockFixedAssetSeeder.seedSimpleData();
            mockImportDocumentSeeder.seedSimpleData();
            mockUserDataSeeder.seedUserDefaults();

        } catch (Exception e) {
            log.error("Data initialization failed: {}", e.getMessage(), e);
        } finally {
            SecurityContextHolder.clearContext();
            TenantContext.clear();
        }

        log.info("Data initialization completed.");
    }
}
