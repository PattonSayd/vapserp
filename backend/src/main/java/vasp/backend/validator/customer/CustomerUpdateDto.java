package vasp.backend.validator.customer;
import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.customer.address.AddressDto;

import java.util.List;


/**
 * DTO for partial updates of a Customer.
 * Each field is a JsonNullable, so you can distinguish between:
 *  - undefined → not included in JSON
 *  - null      → explicitly set to null
 *  - value     → provided with data
 */
public record CustomerUpdateDto(
        JsonNullable<String> code,
        JsonNullable<String> name,
        JsonNullable<List<JsonPatchRequest<AddressDto>>> addresses
) {

}
