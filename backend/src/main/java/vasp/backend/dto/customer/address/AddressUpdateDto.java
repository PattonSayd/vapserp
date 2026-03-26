package vasp.backend.dto.customer.address;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record AddressUpdateDto(  @Schema(type = "Integer", description = "addressNo")
                                 JsonNullable<Integer> addressNo,
                                 @Schema(type = "String", description = "address")
                                 JsonNullable<String> address,
                                 @Schema(type = "String", description = "street")
                                 JsonNullable<String> street,
                                 @Schema(type = "String", description = "buildingNumber",maxLength = 20)
                                 JsonNullable<String> buildingNumber,
                                 @Schema(type = "String", description = "latitude",maxLength = 20)
                                 JsonNullable<String> latitude,
                                 @Schema(type = "String", description = "longitude",maxLength = 20)
                                 JsonNullable<String> longitude,
                                 @Schema(type = "String", description = "postalCode")
                                 JsonNullable<String> postalCode,
                                 @Schema(type = "UUID", description = "countryId")
                                 JsonNullable<UUID> countryId,
                                 @Schema(type = "UUID", description = "cityId")
                                 JsonNullable<UUID> cityId,
                                 @Schema(type = "UUID", description = "districtId")
                                 JsonNullable<UUID> districtId,
                                 @Schema(type = "UUID", description = "customerId")
                                 JsonNullable<UUID> customerId,
                                 @Schema(type = "UUID", description = "storeBranchId")
                                 JsonNullable<UUID> storeBranchId) {


}
