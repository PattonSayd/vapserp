package vasp.backend.controller.security;

import jakarta.validation.constraints.Max;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.config.TenantContext;
import vasp.backend.sandbox.*;

import java.util.HashMap;
import java.util.Map;

/**
 * Controller for data initialization operations.
 * This controller provides endpoints for initializing mock data for development and testing purposes.
 */
@Slf4j
@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
public class DataInitializerController {

    private final MockTenantDataBuilder mockTenantDataBuilder;
    private final MockUserDataSeeder mockUserDataSeeder;
    private final MockStockDataSeeder mockStockDataSeeder;
    private final MockWarehouseDataSeeder mockWarehouseDataSeeder;
    private final MockModuleDataSeeder mockModuleDataSeeder;
    private final MockCustomerDataSeeder mockCustomerDataSeeder;
    private final MockWarehouseEntryDataSeeder warehouseEntryDataSeeder;
    /**
     * Initialize only tenant schema (create/clean/migrate). No users or permissions are created.
     */
    @GetMapping("/initialize-schema")
    public ResponseWrapper<Map<String, Object>> initializeSchemaOnly() {
        log.info("Starting SCHEMA-ONLY initialization via API endpoint...");
        Map<String, Object> result = mockTenantDataBuilder.initializeHetznerTenantSchemaOnly();
        return ResponseWrapper.success(result, "Schema initialization completed");
    }

    /**
     * Initialize only default field permissions for existing users via MockUserPermissions.
     * Assumes users and roles already exist in the schema.
     */
//    @GetMapping("/initialize-users")
//    public ResponseWrapper<Map<String, Object>> initializeUsersOnly() {
//        log.info("Starting USERS-ONLY initialization (permissions) via API endpoint...");
//        String schema = "hetzner";
//        try {
//            TenantContext.setCurrentTenant(schema);
//
//            Map<String, Object> result = new HashMap<>(mockUserDataSeeder.initializeDefaultPermissionsForExistingUsers());
//
//            return ResponseWrapper.success(result, "Users/permissions  data initialization completed");
//        } finally {
//            TenantContext.clear();
//        }
//    }

    /**
     * Initialize only default field permissions for existing users via MockUserPermissions.
     * Assumes users and roles already exist in the schema.
     */
    @GetMapping("/initialize-stocks/{count}")
    public ResponseWrapper<Map<String, Object>> initializeMockStocks(@PathVariable @Max(5000) Integer count) {
        log.info("Starting Stock initialization (permissions) via API endpoint...");
        String schema = "hetzner";
        try {
            TenantContext.setCurrentTenant(schema);
            // Also seed very simple stock data
            Map<String, Object> stockResult = mockStockDataSeeder.seedSimpleStockData(count);
            return ResponseWrapper.success(stockResult, "Stocks/Groups/SubGroups/MainGroups data initialization completed");
        } finally {
            TenantContext.clear();
        }
    }

    @GetMapping("/initialize-warehouse/{count}")
    public ResponseWrapper<Map<String, Object>> initializeMockWarehouses(@PathVariable @Max(5000) Integer count) {
        log.info("Starting Warehouse initialization (permissions) via API endpoint...");
        String schema = "hetzner";
        try {
            TenantContext.setCurrentTenant(schema);
            // Also seed very simple stock data
            Map<String, Object> stockResult = mockWarehouseDataSeeder.seedSimpleWarehouseData(count);
            return ResponseWrapper.success(stockResult, "Warehouse data initialization completed");
        } finally {
            TenantContext.clear();
        }
    }

    @GetMapping("/initialize-customers/{count}")
    public ResponseWrapper<Map<String, Object>> initializeMockCustomers(@PathVariable @Max(5000) Integer count) {
        log.info("Starting Customer initialization (permissions) via API endpoint...");
        String schema = "hetzner";
        try {
            TenantContext.setCurrentTenant(schema);
            // Also seed very simple stock data
            Map<String, Object> stockResult = mockCustomerDataSeeder.seedSimpleCustomerData(count);
            return ResponseWrapper.success(stockResult, "Customers/SubGroups/MainGroups/Currency/Representative/Areas/PriceType data initialization completed");
        } finally {
            TenantContext.clear();
        }
    }

    @GetMapping("/warehouse-entry/{count}/{colorCount}")
    public ResponseWrapper<Map<String, Object>> initializeWarehouseEntry(@PathVariable @Max(10) Integer count,@Max(10) Integer colorCount) {
        log.info("Starting Customer initialization (permissions) via API endpoint...");
        String schema = "hetzner";
        try {
            TenantContext.setCurrentTenant(schema);
            // Also seed very simple stock data
            Map<String, Object> stockResult = warehouseEntryDataSeeder.seedSimpleWarehouseEntryData(count,colorCount);
            return ResponseWrapper.success(stockResult, "Warehouse Entry data initialization completed");
        } finally {
            TenantContext.clear();
        }
    }


    /**
     * Initialize only modules.
     * Assumes modules already exist in the schema.
     */
//    @GetMapping("/initialize-modules")
//    public ResponseWrapper<Map<String, Object>> initializeModules() {
//        log.info("Starting USERS-ONLY initialization (permissions) via API endpoint...");
//        String schema = "hetzner";
//        try {
//            TenantContext.setCurrentTenant(schema);
//            // Also seed very simple stock data
//            Map<String, Object> result = mockModuleDataSeeder.seedDefaultModules();
//            return ResponseWrapper.success(result, "Modules data initialization completed");
//        } finally {
//            TenantContext.clear();
//        }
//    }
}