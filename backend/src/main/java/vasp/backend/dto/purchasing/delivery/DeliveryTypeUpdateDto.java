package vasp.backend.dto.purchasing.delivery;

import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;
import org.openapitools.jackson.nullable.JsonNullable;

@Getter
@Setter
public class DeliveryTypeUpdateDto {
    private JsonNullable<@Size(max = 100) String> dtyName = JsonNullable.undefined();
    private JsonNullable<@Size(max = 200) String> dtyDescription = JsonNullable.undefined();
}

