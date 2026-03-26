package vasp.backend.dto.stock.image;

import vasp.backend.entities.stock.StockImage;

import java.time.Instant;
import java.util.UUID;

public record StockImageDto(
        UUID id,
        String fileName,
        String objectName,
        String contentType,
        Long fileSize,
        boolean isPrimary,
        Integer displayOrder,
        String altText,
        String presignedUrl,
        Instant createdAt
) {
    public static StockImageDto fromEntity(StockImage image, String presignedUrl) {
        return new StockImageDto(
                image.getId(),
                image.getFileName(),
                image.getObjectName(),
                image.getContentType(),
                image.getFileSize(),
                image.isPrimary(),
                image.getDisplayOrder(),
                image.getAltText(),
                presignedUrl,
                image.getCreatedAt()
        );
    }
}
