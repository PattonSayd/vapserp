package vasp.backend.config;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.enums.SecuritySchemeType;
import io.swagger.v3.oas.annotations.info.Info;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.security.SecurityScheme;
import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.License;
import io.swagger.v3.oas.models.media.ArraySchema;
import io.swagger.v3.oas.models.media.ObjectSchema;
import io.swagger.v3.oas.models.media.StringSchema;
import io.swagger.v3.oas.models.servers.Server;
import org.springdoc.core.models.GroupedOpenApi;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

import java.util.List;
import java.util.Map;

@Configuration
@OpenAPIDefinition(info = @Info(title = "Vasp ERP Backend API", version = "1.0",
        description = "API documentation for Vasp ERP Backend"),
        security = {@SecurityRequirement(name = "bearerAuth")}
)
@SecurityScheme(name = "bearerAuth", description = "JWT auth description", scheme = "bearer",
        type = SecuritySchemeType.HTTP, bearerFormat = "JWT")
public class OpenApiConfig {

    @Value("${server.port:8080}")
    private String serverPort;

    @Bean
    @Profile("!prod")  // For development and test profiles
    public OpenAPI devOpenAPI() {
        Server devServer = new Server()
                .url("http://localhost:" + serverPort)
                .description("Development server");

        Server prodServer = new Server()
                .url("https://backend.vaps.uk")
                .description("Production server");

        License customLicense = new License()
                .name("Lisans")
                .url("https://vaps.uk/license");

        Components components = getComponents();

        return new OpenAPI()
                .info(new io.swagger.v3.oas.models.info.Info()
                        .title("Vasp ERP Backend API")
                        .version("1.0.0")
                        .description("API documentation for Vasp ERP Backend")
                        .license(customLicense))
                .servers(List.of(devServer, prodServer))
                .components(components); // Dev server first for local development
    }

    @Bean
    @Profile("prod")  // For production profile
    public OpenAPI prodOpenAPI() {
        Server prodServer = new Server()
                .url("https://backend.vaps.uk")
                .description("Production server");

        Server devServer = new Server()
                .url("http://localhost:" + serverPort)
                .description("Development server");

        License customLicense = new License()
                .name("Lisans")
                .url("https://vaps.uk/license");

        Components components = getComponents();


        return new OpenAPI()
                .info(new io.swagger.v3.oas.models.info.Info()
                        .title("Vasp ERP Backend API")
                        .version("1.0.0")
                        .description("API documentation for Vasp ERP Backend")
                        .license(customLicense))
                .servers(List.of(prodServer, devServer))
                .components(components); // Prod server first for production

    }

    private static Components getComponents() {
        ArraySchema jsonPatchSchema = (ArraySchema) new ArraySchema()
                .items(new ObjectSchema()
                        .addProperty("op", new StringSchema().example("replace"))
                        .addProperty("path", new StringSchema().example("/name"))
                        .addProperty("value", new StringSchema().example("Test Name"))
                )
                .example(List.of(
                        Map.of(
                                "op", "replace",
                                "path", "/name",
                                "value", "Test Name"
                        ),
                        Map.of(
                                "op", "replace",
                                "path", "/code",
                                "value", "Test Code"
                        )
                ));

        return new Components().addSchemas("JsonPatch", jsonPatchSchema);
    }

    @Bean
    public GroupedOpenApi publicApi() {
        return GroupedOpenApi.builder()
                .group("tenant")
                .addOperationCustomizer(new ApiGroupOperationCustomizer("superadmin", true)) // excludeMode = true
                .build();
    }

    @Bean
    public GroupedOpenApi superAdminApi() {
        return GroupedOpenApi.builder()
                .group("super-admin")
                .addOperationCustomizer(new ApiGroupOperationCustomizer("superadmin", false)) // excludeMode = false
                .build();
    }
}