package vasp.backend.dto;

public record FieldNamesWithPermissionsDto(String fieldName, Boolean canEdit, Boolean canView) {
}
