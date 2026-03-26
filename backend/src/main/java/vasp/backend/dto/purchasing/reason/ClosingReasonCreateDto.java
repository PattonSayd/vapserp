package vasp.backend.dto.purchasing.reason;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import vasp.backend.annotations.text.NotEmptyOrNull;

public record ClosingReasonCreateDto(    @NotEmptyOrNull
                                                                          String name,
                                                                         @Size(max = 200)
                                                                         String description) {}

