package vasp.backend.dto.purchasing.delivery;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class DeliveryTypeCreateDto {
    @NotBlank
    @Size(max = 100)
    private String dtyName;

    @Size(max = 200)
    private String dtyDescription;
}

