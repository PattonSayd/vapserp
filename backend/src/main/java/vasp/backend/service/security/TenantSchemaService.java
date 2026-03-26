package vasp.backend.service.security;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

@Service
@Slf4j
public class TenantSchemaService {

    private final DataSource dataSource;

    public TenantSchemaService(DataSource dataSource) {
        this.dataSource = dataSource;
    }
    public void createSchema(String schemaName) {
        log.info("Creating database schema: {}", schemaName);

        try (Connection connection = dataSource.getConnection();
             Statement statement = connection.createStatement()) {
             // Create schema
             statement.execute("CREATE SCHEMA IF NOT EXISTS \"" + schemaName + "\"");
             log.info("Database schema '{}' created successfully", schemaName);
        } catch (SQLException e) {
            log.error("Failed to create schema '{}': {}", schemaName, e.getMessage(), e);
            throw new RuntimeException("Failed to create schema for tenant: " + schemaName, e);
        }
        log.info("Flyway migrations completed for schema: {}", schemaName);
    }


    public void dropTenantSchema(String schemaName) {
        log.info("Dropping database schema: {}", schemaName);

        try (Connection connection = dataSource.getConnection();
             Statement statement = connection.createStatement()) {

            statement.execute("DROP SCHEMA IF EXISTS " + schemaName + " CASCADE");
            log.info("Database schema '{}' dropped successfully", schemaName);

        } catch (SQLException e) {
            log.error("Failed to drop schema '{}': {}", schemaName, e.getMessage(), e);
            throw new RuntimeException("Failed to drop schema: " + schemaName, e);
        }
    }
}
