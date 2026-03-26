package vasp.backend.service.storage;

import io.minio.*;
import io.minio.http.Method;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import vasp.backend.config.TenantContext;

import java.util.UUID;
import java.util.concurrent.TimeUnit;

@Service
@Slf4j
public class MinioService {

    private final MinioClient minioClient;
    private final MinioClient minioClientForPresignedUrls;
    
    @Value("${minio.bucket-name}")
    private String bucketName;

    @Value("${minio.presigned-url-expiry-minutes:15}")
    private int presignedUrlExpiryMinutes;

    public MinioService(MinioClient minioClient, 
                       MinioClient minioClientForPresignedUrls) {
        this.minioClient = minioClient;
        this.minioClientForPresignedUrls = minioClientForPresignedUrls;
    }

    /**
     * Upload a file to MinIO
     *
     * @param file        The file to upload
     * @param objectName  The object name (path) in MinIO
     * @return The object name
     */
    public String uploadFile(MultipartFile file, String objectName) {
        try {
            minioClient.putObject(
                    PutObjectArgs.builder()
                            .bucket(bucketName)
                            .object(objectName)
                            .stream(file.getInputStream(), file.getSize(), -1)
                            .contentType(file.getContentType())
                            .build()
            );
            log.info("File uploaded successfully: {}", objectName);
            return objectName;
        } catch (Exception e) {
            log.error("Error uploading file to MinIO: {}", objectName, e);
            throw new RuntimeException("Failed to upload file: " + e.getMessage(), e);
        }
    }

    /**
     * Delete a file from MinIO
     *
     * @param objectName The object name to delete
     */
    public void deleteFile(String objectName) {
        try {
            minioClient.removeObject(
                    RemoveObjectArgs.builder()
                            .bucket(bucketName)
                            .object(objectName)
                            .build()
            );
            log.info("File deleted successfully: {}", objectName);
        } catch (Exception e) {
            log.error("Error deleting file from MinIO: {}", objectName, e);
            throw new RuntimeException("Failed to delete file: " + e.getMessage(), e);
        }
    }

    /**
     * Generate a pre-signed URL for temporary access to a file
     * Uses external endpoint client for correct signature generation
     * This URL expires after the configured time (default 15 minutes)
     *
     * @param objectName The object name
     * @return Pre-signed URL with external endpoint and valid signature
     */
    public String getPresignedUrl(String objectName) {
        try {
            // Use external endpoint client to generate URL with correct signature
            return minioClientForPresignedUrls.getPresignedObjectUrl(
                    GetPresignedObjectUrlArgs.builder()
                            .method(Method.GET)
                            .bucket(bucketName)
                            .object(objectName)
                            .expiry(presignedUrlExpiryMinutes, TimeUnit.MINUTES)
                            .build()
            );
        } catch (Exception e) {
            log.error("Error generating pre-signed URL for: {}", objectName, e);
            throw new RuntimeException("Failed to generate pre-signed URL: " + e.getMessage(), e);
        }
    }

    /**
     * Generate a unique object name for a file with tenant isolation
     * Format: {tenant}/stocks/{stockId}/{uuid}{extension}
     *
     * @param stockId  The stock ID
     * @param fileName The original file name
     * @return Unique object name with tenant prefix
     */
    public String generateObjectName(UUID stockId, String fileName) {
        String tenant = TenantContext.getCurrentTenant();
        if (tenant == null || tenant.isEmpty()) {
            log.warn("No tenant context found, using 'default' tenant");
            tenant = "default";
        }
        
        String extension = "";
        int lastDotIndex = fileName.lastIndexOf('.');
        if (lastDotIndex > 0) {
            extension = fileName.substring(lastDotIndex);
        }
        
        String objectName = String.format("%s/stocks/%s/%s%s", tenant, stockId, UUID.randomUUID(), extension);
        log.debug("Generated object name: {} for tenant: {}", objectName, tenant);
        
        return objectName;
    }
}
