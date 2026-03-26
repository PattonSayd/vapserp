package vasp.backend.dto.stock.batch;

import com.fasterxml.jackson.annotation.JsonFormat;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.batch.Batch;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record BatchReadDto (
        UUID id,
        String code,
        NamedRef product,
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate manufacturerDate,
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate expireDate,
        String description,
        BigDecimal grossWeight,
        BigDecimal netWeight,
        BigDecimal width,
        BigDecimal length,
        BigDecimal height,
        BigDecimal gravity,
        String customCode1,
        String customCode2,
        String customCode3,
        String customCode4,
        String customCode5,
        String customCode6,
        String customCode7,
        String customCode8,
        String customCode9,
        String customCode10,
        AuditableDtoImpl auditable
){

    public static BatchReadDto fromEntity(Batch batch){
        return new BatchReadDto(
                batch.getId(),
                batch.getCode(),
                batch.getStock() != null ? new NamedRef(batch.getStock().getId(),batch.getStock().getName()) : null,
                batch.getManufacturerDate(),
                batch.getExpireDate(),
                batch.getDescription(),
                batch.getGrossWeight(),
                batch.getNetWeight(),
                batch.getWidth(),
                batch.getLength(),
                batch.getHeight(),
                batch.getGravity(),
                batch.getCustomCode1(),
                batch.getCustomCode2(),
                batch.getCustomCode3(),
                batch.getCustomCode4(),
                batch.getCustomCode5(),
                batch.getCustomCode6(),
                batch.getCustomCode7(),
                batch.getCustomCode8(),
                batch.getCustomCode9(),
                batch.getCustomCode10(),
                AuditableMapper.fromEntity(batch)
        );
    }
}
