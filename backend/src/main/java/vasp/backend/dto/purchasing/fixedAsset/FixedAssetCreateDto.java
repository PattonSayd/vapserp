package vasp.backend.dto.purchasing.fixedAsset;

import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.purchasing.*;
import vasp.backend.entities.stock.Unit;

import java.util.UUID;

public record FixedAssetCreateDto(
        @NotEmptyOrNull String code,
        @NotEmptyOrNull String name,
        String description,
        @NotEmptyOrNull UUID unitId,
        UUID assignedDepartmentId,
        UUID assignedEmployeeId,
        UUID mainGroupId,
        UUID subGroupId,
        @OnlyPositiveNumber Double depreciationRate,
        UUID accountingGroupId
) {

    public static FixedAsset toEntity(FixedAssetCreateDto dto, Unit unit,
                                      AssignedDepartment assignedDepartment,
                                      Employee assignedEmployee,
                                      FixedAssetsMainGroup mainGroup,
                                      FixedAssetsSubGroup subGroup,
                                      FixedAssetsAccountingGroup accountingGroup) {
        FixedAsset entity = new FixedAsset();
        entity.setCode(dto.code());
        entity.setName(dto.name());
        entity.setDescription(dto.description());
        entity.setUnit(unit);
        entity.setAssignedDepartment(assignedDepartment);
        entity.setAssignedEmployee(assignedEmployee);
        entity.setMainGroup(mainGroup);
        entity.setSubGroup(subGroup);
        entity.setDepreciationRate(dto.depreciationRate());
        entity.setAccountingGroup(accountingGroup);
        return entity;
    }

    public static FixedAssetCreateDto fromEntity(FixedAsset entity) {
        return new FixedAssetCreateDto(
                entity.getCode(),
                entity.getName(),
                entity.getDescription(),
                entity.getUnit() != null ? entity.getUnit().getId() : null,
                entity.getAssignedDepartment() != null ? entity.getAssignedDepartment().getId() : null,
                entity.getAssignedEmployee() != null ? entity.getAssignedEmployee().getId() : null,
                entity.getMainGroup() != null ? entity.getMainGroup().getId() : null,
                entity.getSubGroup() != null ? entity.getSubGroup().getId() : null,
                entity.getDepreciationRate(),
                entity.getAccountingGroup() != null ? entity.getAccountingGroup().getId() : null
        );
    }
}


