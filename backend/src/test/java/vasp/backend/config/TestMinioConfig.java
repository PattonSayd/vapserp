package vasp.backend.config;

import io.minio.MinioClient;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Primary;
import org.springframework.context.annotation.Profile;

/**
 * MinIO test configuration.
 * 
 * Creates a mock MinIO client for testing without real connections.
 */
@TestConfiguration
@Profile("test")
public class TestMinioConfig {

    @Value("${minio.endpoint}")
    private String minioEndpoint;

    @Bean
    @Primary
    public MinioClient minioClient() {
        return MinioClient.builder()
                .endpoint(minioEndpoint)
                .credentials("test", "test")
                .build();
    }
}
