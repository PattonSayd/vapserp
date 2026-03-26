package vasp.backend.dto;

import vasp.backend.entities.movement.MovementGroup;

import java.util.UUID;

public record MovementGroupDto(UUID id,String name) {


    public static MovementGroupDto fromEntity(MovementGroup entity){
        return new MovementGroupDto(entity.getId(),entity.getName());
    }


}
