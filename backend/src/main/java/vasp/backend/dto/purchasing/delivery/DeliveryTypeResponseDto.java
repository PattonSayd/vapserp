package vasp.backend.dto.purchasing.delivery;

import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.purchasing.DeliveryType;
import java.util.UUID;

@Getter
@Setter
public class DeliveryTypeResponseDto {
    private UUID id;
    private String dtyName;
    private String dtyDescription;

    public static DeliveryTypeResponseDto toDto(DeliveryType entity) {
        DeliveryTypeResponseDto dto = new DeliveryTypeResponseDto();
        dto.setId(entity.getId());
        dto.setDtyName(entity.getName());
        dto.setDtyDescription(entity.getDescription());
        return dto;
    }
}

