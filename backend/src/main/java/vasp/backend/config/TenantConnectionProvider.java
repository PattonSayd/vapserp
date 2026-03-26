package vasp.backend.config;

import org.hibernate.engine.jdbc.connections.spi.AbstractDataSourceBasedMultiTenantConnectionProviderImpl;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Multi-tenant connection provider for schema-based tenancy
 */
@Component
public class TenantConnectionProvider extends AbstractDataSourceBasedMultiTenantConnectionProviderImpl {

    private static final Logger log = LoggerFactory.getLogger(TenantConnectionProvider.class);
    private static final String DEFAULT_TENANT = "public";
    

    private final DataSource dataSource;
    
    private final Map<String, String> tenantSchemas = new ConcurrentHashMap<>();

    public TenantConnectionProvider(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    @Override
    protected DataSource selectAnyDataSource() {
        return dataSource;
    }

    @Override
    protected DataSource selectDataSource(Object tenantIdentifier) {
        return dataSource;
    }

    @Override
    public Connection getConnection(Object tenantIdentifier) throws SQLException {
        Connection connection = super.getConnection(tenantIdentifier);
        
        // Set the schema for the connection
        String schemaName = getSchemaName(tenantIdentifier != null ? tenantIdentifier.toString() : null);
        
        try {
            connection.createStatement().execute("SET search_path TO " + schemaName);
            // Verify schema exists by trying to access it (only for non-public schemas)
            if (!DEFAULT_TENANT.equals(tenantIdentifier) && !"public".equals(schemaName)) {
                try (var stmt = connection.createStatement();
                     var rs = stmt.executeQuery("SELECT 1 FROM information_schema.schemata WHERE schema_name = '" + schemaName + "'")) {
                    if (!rs.next()) {
                        throw new SQLException("Schema " + schemaName + " does not exist");
                    }
                }
            }
        } catch (SQLException e) {
            // Log the error for debugging
            log.error("Failed to set search_path to {}: {}", schemaName, e.getMessage(), e);
            
            // If it's not the default tenant and schema doesn't exist, this is an error
            if (!DEFAULT_TENANT.equals(tenantIdentifier) && !"public".equals(schemaName)) {
                throw new SQLException("Schema " + schemaName + " does not exist for tenant " + tenantIdentifier, e);
            }
            
            // Fall back to public only for default tenant
            connection.createStatement().execute("SET search_path TO public");
        }
        
        return connection;
    }

    private String getSchemaName(String tenantIdentifier) {
        if (tenantIdentifier == null || DEFAULT_TENANT.equals(tenantIdentifier)) {
            return "public";
        }
        
        // Convert tenant name to schema name (e.g., "hetzner" -> "hetzner")
        return tenantIdentifier.toLowerCase();
    }
    
    public void addTenantSchema(String tenantName, String schemaName) {
        tenantSchemas.put(tenantName, schemaName);
    }
}