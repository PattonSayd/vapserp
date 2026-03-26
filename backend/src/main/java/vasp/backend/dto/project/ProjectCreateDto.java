package vasp.backend.dto.project;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.enums.ProjectStatus;

import java.time.Instant;
import java.util.UUID;


public record ProjectCreateDto(UUID id,
                               @NotEmptyOrNull
                               String name,
                               UUID customerId,
                               UUID responsibilityCenter,
                               UUID areaId,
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
                               String reasonForCompleteDelay
) {

}