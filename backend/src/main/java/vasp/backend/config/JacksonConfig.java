package vasp.backend.config;

import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import org.openapitools.jackson.nullable.JsonNullableModule;
import org.springframework.boot.autoconfigure.jackson.Jackson2ObjectMapperBuilderCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class JacksonConfig {

    @Bean
    public Jackson2ObjectMapperBuilderCustomizer jacksonCustomizer() {
        return builder -> builder
                // ✅ Register your modules in addition to Spring’s defaults
                .modulesToInstall(JsonNullableModule.class, JavaTimeModule.class)
                // ✅ Keep Spring’s own modules (like PageJacksonModule)
                .featuresToDisable(SerializationFeature.WRITE_DATES_AS_TIMESTAMPS)
                // ✅ Optional: keep global validation behavior
                .failOnUnknownProperties(true);
    }
}
