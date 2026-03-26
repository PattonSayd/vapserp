package vasp.backend.service.stock;

import jakarta.transaction.Transactional;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import vasp.backend.dto.stock.image.StockImageDto;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockImage;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.StockRepository;
import vasp.backend.repository.stock.StockImageRepository;
import vasp.backend.service.storage.MinioService;

import java.util.Arrays;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@Slf4j
public class StockImageService {

    private final StockImageRepository stockImageRepository;
    private final StockRepository stockRepository;
    private final MinioService minioService;
    
    @Value("${minio.max-file-size-mb:5}")
    private int maxFileSizeMb;
    
    @Value("${minio.allowed-content-types}")
    private String allowedContentTypesStr;

    public StockImageService(StockImageRepository stockImageRepository,
                             StockRepository stockRepository,
                             MinioService minioService) {
        this.stockImageRepository = stockImageRepository;
        this.stockRepository = stockRepository;
        this.minioService = minioService;
    }

    /**
     * Upload one or more images for a stock
     * Supports both single and multiple file upload
     *
     * @param files        Array of files to upload (can be 1 or more)
     * @param stockId      Stock ID
     * @param primaryIndex Index of the file that should be primary (0-based)
     * @return List of uploaded image DTOs
     */
    @Transactional
    public List<StockImageDto> uploadMultipleImages(MultipartFile[] files, UUID stockId, Integer primaryIndex) {
        if (files == null || files.length == 0) {
            throw new IllegalArgumentException("No files provided");
        }

        // Check if stock exists
        Stock stock = stockRepository.findById(stockId)
                .orElseThrow(() -> new NotFoundException("Stock not found: " + stockId));

        // Validate all files first
        for (MultipartFile file : files) {
            validateFile(file);
        }

        // Clear primary if we're setting a new one
        if (primaryIndex != null && primaryIndex >= 0 && primaryIndex < files.length) {
            clearPrimaryImages(stockId);
        }

        List<StockImageDto> uploadedImages = new java.util.ArrayList<>();

        for (int i = 0; i < files.length; i++) {
            MultipartFile file = files[i];
            
            // Generate unique object name
            String objectName = minioService.generateObjectName(stockId, file.getOriginalFilename());

            // Upload to MinIO
            minioService.uploadFile(file, objectName);

            // Create entity
            StockImage stockImage = new StockImage();
            stockImage.setStock(stock);
            stockImage.setFileName(file.getOriginalFilename());
            stockImage.setObjectName(objectName);
            stockImage.setContentType(file.getContentType());
            stockImage.setFileSize(file.getSize());
            stockImage.setDisplayOrder(i);
            stockImage.setAltText(file.getOriginalFilename());

            // Set as primary if this is the primary index
            if(primaryIndex != null){
                stockImage.setPrimary(i == primaryIndex);
            }

            stockImage = stockImageRepository.save(stockImage);

            // Generate pre-signed URL
            String presignedUrl = minioService.getPresignedUrl(objectName);

            uploadedImages.add(StockImageDto.fromEntity(stockImage, presignedUrl));
        }

        return uploadedImages;
    }

    /**
     * Get all images for a stock
     */
    public List<StockImageDto> getStockImages(UUID stockId) {
        List<StockImage> images = stockImageRepository.findByStockIdOrderByDisplayOrderAsc(stockId);

        return images.stream()
                .map(image -> {
                    String presignedUrl = minioService.getPresignedUrl(image.getObjectName());
                    return StockImageDto.fromEntity(image, presignedUrl);
                })
                .collect(Collectors.toList());
    }

    /**
     * Delete an image
     */
    @Transactional
    public void deleteImage(UUID imageId) {
        StockImage image = stockImageRepository.findById(imageId)
                .orElseThrow(() -> new NotFoundException("Image not found: " + imageId));

        // Delete from MinIO
        try {
            minioService.deleteFile(image.getObjectName());
        } catch (Exception e) {
            log.error("Failed to delete file from MinIO: {}", image.getObjectName(), e);
            // Continue with database deletion even if MinIO deletion fails
        }

        // Delete from database
        stockImageRepository.delete(image);
    }

    /**
     * Set an image as primary
     */
    @Transactional
    public StockImageDto setPrimaryImage(UUID imageId) {
        StockImage image = stockImageRepository.findById(imageId)
                .orElseThrow(() -> new NotFoundException("Image not found: " + imageId));

        // Clear other primary images for this stock
        clearPrimaryImages(image.getStock().getId());

        // Set this as primary
        image.setPrimary(true);
        image = stockImageRepository.save(image);

        String presignedUrl = minioService.getPresignedUrl(image.getObjectName());
        return StockImageDto.fromEntity(image, presignedUrl);
    }

    /**
     * Update image display order
     */
    @Transactional
    public StockImageDto updateDisplayOrder(UUID imageId, Integer displayOrder) {
        StockImage image = stockImageRepository.findById(imageId)
                .orElseThrow(() -> new NotFoundException("Image not found: " + imageId));

        image.setDisplayOrder(displayOrder);
        image = stockImageRepository.save(image);

        String presignedUrl = minioService.getPresignedUrl(image.getObjectName());
        return StockImageDto.fromEntity(image, presignedUrl);
    }

    /**
     * Clear all primary images for a stock
     * Business logic: Only one image can be primary per stock
     */
    private void clearPrimaryImages(UUID stockId) {
        List<StockImage> primaryImages = stockImageRepository.findByStockIdAndIsPrimaryTrue(stockId);
        
        if (!primaryImages.isEmpty()) {
            primaryImages.forEach(image -> image.setPrimary(false));
            stockImageRepository.saveAll(primaryImages);
        }
    }

    /**
     * Validate uploaded file
     */
    private void validateFile(MultipartFile file) {
        if (file.isEmpty()) {
            throw new IllegalArgumentException("File is empty");
        }

        long maxFileSizeBytes = maxFileSizeMb * 1024L * 1024L;
        if (file.getSize() > maxFileSizeBytes) {
            throw new IllegalArgumentException(
                String.format("File size exceeds maximum allowed size of %dMB", maxFileSizeMb)
            );
        }

        String contentType = file.getContentType();
        List<String> allowedTypes = Arrays.asList(allowedContentTypesStr.split(","));
        
        if (contentType == null || !allowedTypes.contains(contentType.toLowerCase())) {
            throw new IllegalArgumentException(
                String.format("Invalid file type. Allowed types: %s", String.join(", ", allowedTypes))
            );
        }
    }
}
