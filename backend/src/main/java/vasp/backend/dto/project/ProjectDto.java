package vasp.backend.dto.project;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.Project;
import vasp.backend.enums.ProjectStatus;

import java.time.Instant;
import java.util.UUID;

public record ProjectDto(UUID id, String name, NamedRef customer, NamedRef responsibilityCenter, NamedRef area,
                         ProjectStatus status,
                         String description,
                         Long day,
                         Long hour,
                         Long minutes,
                         Instant estimatedStartDate,
                         Instant estimatedCompleteDate,
                         Instant startDate,
                         Instant completeDate,
                         String reasonForStartDelay,
                         String reasonForCompleteDelay,
                         AuditableDtoImpl auditable
) {

    public static ProjectDto fromEntity(Project project, Long day, Long hour, Long minutes) {
        return new ProjectDto(project.getId(),
                project.getName(),
                project.getCustomer() != null ? new NamedRef(project.getCustomer().getId(), project.getCustomer().getName()) : null,
                project.getResponsibilityCenter() != null ? new NamedRef(project.getResponsibilityCenter().getId(), project.getResponsibilityCenter().getName()) : null,
                project.getArea() != null ? new NamedRef(project.getArea().getId(), project.getArea().getName()) : null,
                project.getStatus(),
                project.getDescription(),
                day,
                hour,
                minutes,
                project.getEstimatedStartDate(),
                project.getEstimatedCompleteDate(),
                project.getStartDate(),
                project.getCompleteDate(),
                project.getReasonForStartDelay(),
                project.getReasonForCompleteDelay(),
                AuditableMapper.fromEntity(project));
    }
}
