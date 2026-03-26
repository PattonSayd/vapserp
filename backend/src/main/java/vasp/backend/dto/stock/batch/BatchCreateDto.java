package vasp.backend.dto.stock.batch;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Size;
import lombok.Builder;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.batch.Batch;
import vasp.backend.entities.stock.Stock;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

@Builder
public record BatchCreateDto(@NotEmptyOrNull String code,
                             @NotEmptyOrNull
                             UUID productId,
                             @JsonFormat(pattern = "yyyy-MM-dd")
                             LocalDate manufacturerDate,
                             @JsonFormat(pattern = "yyyy-MM-dd")
                             LocalDate expireDate,
                             String description,
                             @OnlyPositiveNumber
                             BigDecimal grossWeight,
                             @OnlyPositiveNumber
                             BigDecimal netWeight,
                             @OnlyPositiveNumber
                             BigDecimal width,
                             @OnlyPositiveNumber
                             BigDecimal length,
                             @OnlyPositiveNumber
                             BigDecimal height,
                             @OnlyPositiveNumber
                             BigDecimal gravity,
                             @Schema(description = "Custom Code 1", example = "CUST001", maxLength = 100)
                            @Size(max = 100)
                             String customCode1,
                             @Schema(description = "Custom Code 2", example = "CUST002", maxLength = 100)
                             @Size(max = 100)
                             String customCode2,
                             @Schema(description = "Custom Code 3", example = "CUST003", maxLength = 100)
                             @Size(max = 100)
                             String customCode3,
                             @Schema(description = "Custom Code 4", example = "CUST004", maxLength = 100)
                             @Size(max = 100)
                             String customCode4,
                             @Schema(description = "Custom Code 5", example = "CUST005", maxLength = 100)
                             @Size(max = 100)
                             String customCode5,
                             @Schema(description = "Custom Code 6", example = "CUST006", maxLength = 100)
                             @Size(max = 100)
                             String customCode6,
                             @Schema(description = "Custom Code 7", example = "CUST007", maxLength = 100)
                             @Size(max = 100)
                             String customCode7,
                             @Schema(description = "Custom Code 8", example = "CUST008", maxLength = 100)
                             @Size(max = 100)
                             String customCode8,
                             @Schema(description = "Custom Code 9", example = "CUST009", maxLength = 100)
                             @Size(max = 100)
                             String customCode9,
                             @Schema(description = "Custom Code 10", example = "CUST010", maxLength = 100)
                             @Size(max = 100)
                             String customCode10
)
{


    public static Batch toEntity(BatchCreateDto dto, Stock stock) {
        Batch  batch = new Batch();
        batch.setCode(dto.code());
        batch.setStock(stock);
        batch.setManufacturerDate(dto.manufacturerDate());
        batch.setExpireDate(dto.expireDate());
        batch.setDescription(dto.description());
        batch.setGrossWeight(dto.grossWeight());
        batch.setNetWeight(dto.netWeight());
        batch.setWidth(dto.width());
        batch.setLength(dto.length());
        batch.setHeight(dto.height());
        batch.setGravity(dto.gravity());
        batch.setCustomCode1(dto.customCode1());
        batch.setCustomCode2(dto.customCode2());
        batch.setCustomCode3(dto.customCode3());
        batch.setCustomCode4(dto.customCode4());
        batch.setCustomCode5(dto.customCode5());
        batch.setCustomCode6(dto.customCode6());
        batch.setCustomCode7(dto.customCode7());
        batch.setCustomCode8(dto.customCode8());
        batch.setCustomCode9(dto.customCode9());
        batch.setCustomCode10(dto.customCode10());
        return batch;
    }

}
