package vasp.backend.dto.purchasing.customs;

import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.importFiles.Customs;

public record CustomsCreateDto(
        @NotEmptyOrNull @Length(max = 100)
        String name
) {

    public static Customs toEntity(CustomsCreateDto dto) {
        Customs entity = new Customs();
        entity.setName(dto.name());
        return entity;
    }

    public static CustomsCreateDto fromEntity(Customs entity) {
        return new CustomsCreateDto(
                entity.getName()
        );
    }
}
