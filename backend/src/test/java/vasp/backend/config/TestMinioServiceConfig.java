package vasp.backend.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Primary;
import org.springframework.context.annotation.Profile;
import vasp.backend.service.storage.MinioService;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

/**
 * Test environment MinioService mock configuration.
 * 
 * Mocks MinioService, no real file operations.
 */
@TestConfiguration
@Profile("test")
public class TestMinioServiceConfig {

    @Value("${minio.endpoint}")
    private String minioEndpoint;

    @Bean
    @Primary
    public MinioService minioService() {
        MinioService mockMinioService = mock(MinioService.class);

        try {
            // uploadFile mock - returns dummy URL using configured endpoint
            when(mockMinioService.uploadFile(any(), any()))
                    .thenReturn(minioEndpoint + "/test-bucket/test-file.jpg");
            
            // getPresignedUrl mock - returns dummy presigned URL
            when(mockMinioService.getPresignedUrl(any()))
                    .thenReturn(minioEndpoint + "/test-bucket/test-file.jpg?presigned=true");
            
        } catch (Exception e) {
            throw new RuntimeException("Failed to setup MinioService mock", e);
        }
        
        return mockMinioService;
    }
}
