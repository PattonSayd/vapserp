package vasp.backend.service.security;

import lombok.extern.slf4j.Slf4j;
import org.flywaydb.core.Flyway;
import org.flywaydb.core.api.output.MigrateResult;
import org.springframework.stereotype.Service;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;

@Slf4j
@Service
public class FlywayTenantService {

    private final DataSource dataSource;

    public FlywayTenantService(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    public void migrateTenantSchema(String schemaName) {
        log.info("Starting Flyway migration for schema: {}", schemaName);
        
        try {
            Flyway flyway = Flyway.configure()
                    .dataSource(dataSource)
                    .schemas(schemaName)
                    .locations("classpath:db/tenant-migration")
                    .table("flyway_schema_history_" + schemaName.replaceAll("[^a-zA-Z0-9]", "_"))
                    .baselineOnMigrate(true)
                    .baselineVersion("0")
                    .cleanDisabled(false)
                    .loggers("slf4j")
                    .load();

            MigrateResult resultOpertaion = flyway.migrate();
            log.info("Flyway migration result:{}", resultOpertaion.success);
            log.info("Flyway migration completed successfully for schema: {}", schemaName);
        } catch (Exception e) { 
            log.error("Flyway migration failed for schema '{}': {}", schemaName, e.getMessage(), e);
            throw new RuntimeException("Migration failed for schema: " + schemaName, e);
        }
    }

    public void repairTenantSchema(String schemaName) {
        log.info("Starting Flyway repair for schema: {}", schemaName);
        
        try {
            Flyway flyway = Flyway.configure()
                    .dataSource(dataSource)
                    .schemas(schemaName)
                    .locations("classpath:db/tenant-migration")
                    .table("flyway_schema_history_" + schemaName.replaceAll("[^a-zA-Z0-9]", "_"))
                    .baselineOnMigrate(true)
                    .baselineVersion("0")
                    .cleanDisabled(false)
                    .load();

            flyway.repair();
            log.info("Flyway repair completed successfully for schema: {}", schemaName);
            
        } catch (Exception e) {
            log.error("Flyway repair failed for schema '{}': {}", schemaName, e.getMessage(), e);
            throw new RuntimeException("Repair failed for schema: " + schemaName, e);
        }
    }

    public void cleanTenantSchema(String schemaName) {
        log.info("Starting Flyway clean for schema: {}", schemaName);
        
        try {
            Flyway flyway = Flyway.configure()
                    .dataSource(dataSource)
                    .schemas(schemaName)
                    .locations("classpath:db/tenant-migration")
                    .table("flyway_schema_history_" + schemaName.replaceAll("[^a-zA-Z0-9]", "_"))
                    .baselineOnMigrate(true)
                    .baselineVersion("0")
                    .cleanDisabled(false)
                    .load();

            flyway.clean();
            log.info("Flyway clean completed successfully for schema: {}", schemaName);
            
        } catch (Exception e) {
            log.error("Flyway clean failed for schema '{}': {}", schemaName, e.getMessage(), e);
            throw new RuntimeException("Clean failed for schema: " + schemaName, e);
        }
    }

    public boolean isSchemaReady(String schemaName) {
        log.debug("Checking if schema '{}' is ready", schemaName);
        try (Connection connection = dataSource.getConnection()) {
            // Set search path to the tenant schema
            connection.createStatement().execute("SET search_path TO " + schemaName);
            // Check if users table exists
            try (ResultSet rs = connection.createStatement().executeQuery(
                    "SELECT 1 FROM information_schema.tables WHERE table_schema = '" + schemaName + "' AND table_name = 'users'")) {
                boolean isReady = rs.next();
                log.debug("Schema '{}' ready status: {}", schemaName, isReady);
                return isReady;
            }
        } catch (SQLException e) {
            log.warn("Failed to check schema '{}' readiness: {}", schemaName, e.getMessage());
            return false;
        }
    }
}