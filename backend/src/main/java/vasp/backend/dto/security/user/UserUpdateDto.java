package vasp.backend.dto.security.user;

import com.fasterxml.jackson.annotation.JsonInclude;
import jakarta.validation.constraints.Email;
import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.text.NotEmptyOrNull;
import org.openapitools.jackson.nullable.JsonNullable;
import io.swagger.v3.oas.annotations.media.Schema;

import java.util.UUID;
@JsonInclude(JsonInclude.Include.NON_NULL)
public record UserUpdateDto(@Length(max = 4, message = "Document Prefix must not exceed 4 characters")
                            @Schema(type = "string",name = "docPrefix")
                            JsonNullable<String> docPrefix,
                            @NotEmptyOrNull
                            @Schema(type = "string",name = "fullName")
                            JsonNullable<String> fullName,
                            @NotEmptyOrNull
                            @Schema(type = "string",name = "rawPassword")
                            JsonNullable<String> rawPassword,
                            @Email(message = "Email must be valid")
                            @Schema(type = "string",name = "email")
                            JsonNullable<String> email,
                            @Schema(type = "string",name = "defaultWarehouseId")
                            JsonNullable<UUID> defaultWarehouseId,
                            @Schema(type = "string",name = "defaultResponsibilityCenterId")
                            JsonNullable<UUID> defaultResponsibilityCenterId,
                            @Schema(type = "string",name = "defaultCashAccountId")
                            JsonNullable<UUID> defaultCashAccountId,
                            @Schema(type = "string",name = "defaultBankId")
                            JsonNullable<UUID> defaultBankId,
                            @Schema(type = "string",name = "defaultCustomerId")
                            JsonNullable<UUID> defaultCustomerId,
                            @Schema(type = "string",name = "defaultProjectId")
                            JsonNullable<UUID> defaultProjectId,
                            @Schema(type = "string",name = "defaultEmployeeId")
                            JsonNullable<UUID> defaultEmployeeId,
                            @Schema(type = "string",name = "defaultSupplierId")
                            JsonNullable<UUID> defaultSupplierId,
                            @Schema(type = "string",name = "userGroupId")
                            JsonNullable<UUID> userGroupId,
                            @NotEmptyOrNull
                            @Schema(type = "string",name = "roleId")
                            JsonNullable<UUID> roleId,
                            @Schema(type = "boolean",name = "isActive")
                            JsonNullable<Boolean> isActive,
                            @Schema(type = "number",name = "usageType")
                            JsonNullable<Integer> usageType) {


}
