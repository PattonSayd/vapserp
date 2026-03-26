package vasp.backend.dto.auditable;

import com.fasterxml.jackson.annotation.JsonProperty;

import java.util.UUID;

public record AuditableDtoImpl(Boolean deleted,
                               UUID createdById,
                               String createdByName
)  {}