package vasp.backend.entities.stock;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.DynamicUpdate;
import vasp.backend.entities.BaseEntity;

@Entity
@Table(name = "stock_images",
        indexes = {
                @Index(name = "idx_stock_image_stock_id", columnList = "stock_id"),
                @Index(name = "idx_stock_image_is_primary", columnList = "isPrimary")
        })
@Getter
@Setter
@DynamicUpdate
public class StockImage extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stock_id", nullable = false)
    private Stock stock;

    @Column(name = "file_name", nullable = false, length = 255)
    private String fileName;

    @Column(name = "object_name", nullable = false, length = 500)
    private String objectName;

    @Column(name = "content_type", length = 100)
    private String contentType;

    @Column(name = "file_size")
    private Long fileSize;

    @Column(name = "is_primary", nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean isPrimary = false;

    @Column(name = "display_order", nullable = false)
    private Integer displayOrder = 0;

    @Column(name = "alt_text", length = 500)
    private String altText;
}
