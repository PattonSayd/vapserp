package vasp.backend.controller.stock;

import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.stock.image.StockImageDto;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.stock.StockImageService;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/stock/images")
public class StockImageController {

    private final StockImageService stockImageService;

    public StockImageController(StockImageService stockImageService) {
        this.stockImageService = stockImageService;
    }

    /**
     * Upload one or more images for a stock
     * Supports both single and multiple file upload
     * Requires PRODUCT_DEFINITION_CARD permission
     */
    @PostMapping(consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<List<StockImageDto>> uploadImages(
            @RequestParam("files") MultipartFile[] files,
            @RequestParam("stockId") UUID stockId,
            @RequestParam(value = "primaryIndex", defaultValue = "0") Integer primaryIndex
    ) {
        try {
            List<StockImageDto> results = stockImageService.uploadMultipleImages(files, stockId, primaryIndex);
            return ResponseWrapper.success(results);
        } catch (Exception e) {
            return ResponseWrapper.error(e.getMessage());
        }
    }

    /**
     * Get all images for a stock
     * Requires PRODUCT_DEFINITION_CARD permission
     */
    @GetMapping("/stock/{stockId}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<List<StockImageDto>> getStockImages(@PathVariable UUID stockId) {
        try {
            List<StockImageDto> images = stockImageService.getStockImages(stockId);
            return ResponseWrapper.success(images);
        } catch (Exception e) {
            return ResponseWrapper.error(e.getMessage());
        }
    }

    /**
     * Delete an image
     * Requires PRODUCT_DEFINITION_CARD permission
     */
    @DeleteMapping("/{imageId}")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<Boolean> deleteImage(@PathVariable UUID imageId) {
        try {
            stockImageService.deleteImage(imageId);
            return ResponseWrapper.success(true);
        } catch (Exception e) {
            return ResponseWrapper.error(e.getMessage());
        }
    }

    /**
     * Set an image as primary
     * Requires PRODUCT_DEFINITION_CARD permission
     */
    @PatchMapping("/{imageId}/set-primary")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<StockImageDto> setPrimaryImage(@PathVariable UUID imageId) {
        try {
            StockImageDto result = stockImageService.setPrimaryImage(imageId);
            return ResponseWrapper.success(result);
        } catch (Exception e) {
            return ResponseWrapper.error(e.getMessage());
        }
    }

    /**
     * Update image display order
     * Requires PRODUCT_DEFINITION_CARD permission
     */
    @PatchMapping("/{imageId}/display-order")
    @BusinessOperation(ModuleItemEnum.PRODUCT_DEFINITION_CARD)
    public ResponseWrapper<StockImageDto> updateDisplayOrder(
            @PathVariable UUID imageId,
            @RequestParam Integer displayOrder
    ) {
        try {
            StockImageDto result = stockImageService.updateDisplayOrder(imageId, displayOrder);
            return ResponseWrapper.success(result);
        } catch (Exception e) {
            return ResponseWrapper.error(e.getMessage());
        }
    }
}
