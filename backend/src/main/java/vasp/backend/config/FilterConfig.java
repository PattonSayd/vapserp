package vasp.backend.config;

import com.fasterxml.jackson.databind.ser.impl.SimpleFilterProvider;
import org.springframework.boot.autoconfigure.jackson.Jackson2ObjectMapperBuilderCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class FilterConfig {
    @Bean
    public Jackson2ObjectMapperBuilderCustomizer filterDefaults() {
        return builder -> builder.filters(
                new SimpleFilterProvider()
                        .setFailOnUnknownId(false) // allow DTOs with @JsonFilter even when no filter is added
        );
    }
}
