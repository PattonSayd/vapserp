package vasp.backend.dto.employee;

import vasp.backend.annotations.text.NotEmptyOrNull;


public record EmployeeCreateDto(
        @NotEmptyOrNull String name) {
}
