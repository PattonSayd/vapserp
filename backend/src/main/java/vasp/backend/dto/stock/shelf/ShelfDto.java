package vasp.backend.dto.stock.shelf;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.Shelf;

import java.util.UUID;

@JsonFilter("SHELF_DEFINITION_CARD")
public record ShelfDto(UUID shelfId,String name,String description, AuditableDtoImpl auditable) {

    public static Shelf toEntity(ShelfDto shelfDto) {
        Shelf shelf = new Shelf();
        shelf.setName(shelfDto.name());
        shelf.setDescription(shelfDto.description());
        return shelf;
    }

    public static ShelfDto fromEntity(Shelf shelf) {
        return new ShelfDto(shelf.getId(),shelf.getName(),shelf.getDescription(), AuditableMapper.fromEntity(shelf));
    }
}
