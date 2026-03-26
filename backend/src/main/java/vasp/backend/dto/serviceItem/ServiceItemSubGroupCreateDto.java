package vasp.backend.dto.serviceItem;

import vasp.backend.annotations.text.NotEmptyOrNull;

import java.util.UUID;

public record ServiceItemSubGroupCreateDto(UUID mainGroupId, @NotEmptyOrNull String name){
}
