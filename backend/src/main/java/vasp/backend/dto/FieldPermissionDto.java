package vasp.backend.dto;

import vasp.backend.entities.security.FieldPermission;

import java.util.UUID;

public record FieldPermissionDto (String docName, String fieldName, Boolean canEdit , Boolean canView,UUID roleId) {


    public static FieldPermission fromDto(FieldPermissionDto dto) {
        FieldPermission fieldPermission = new FieldPermission();
        fieldPermission.setDocName(dto.docName());
        fieldPermission.setFieldName(dto.fieldName());
        fieldPermission.setEdit(dto.canEdit());
        fieldPermission.setView(dto.canView());
        return fieldPermission;
    }

    public static FieldPermissionDto toDto(FieldPermission fieldPermission) {
        return new FieldPermissionDto(fieldPermission.getDocName(), fieldPermission.getFieldName(), fieldPermission.isEdit(), fieldPermission.isView(),fieldPermission.getRoleRef().getId());
    }


}
