package vasp.backend.validator.stock.color;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.color.ColorGroupDetailCreateDto;
import vasp.backend.dto.stock.color.ColorGroupDto;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.repositories.stock.color.ColorRepository;
import vasp.backend.service.stock.color.ColorGroupService;

import java.util.List;
import java.util.UUID;

@Slf4j
@Component
public class ColorGroupDetailValidationImpl implements ColorGroupDetailValidation{

    private final ColorRepository colorRepository;
    private final ColorGroupService colorGroupService;

    public ColorGroupDetailValidationImpl(ColorRepository colorRepository,
                                                                        ColorGroupService colorGroupService) {
        this.colorRepository = colorRepository;
        this.colorGroupService = colorGroupService;
    }

    @Override
    public void validate(ColorGroupDetailCreateDto createDto) {
        //Validate colorIds
        List<UUID> colorIds = createDto.colorIds();
        //Check unique sizeIds
        var uniqueSizeIds = new java.util.HashSet<>(colorIds);
        if (uniqueSizeIds.size() != colorIds.size()) {
            throw new AlreadyExistsException("Duplicate colorIds in request");
        }

        //Check existence of sizeIds
        List<Color> colors = colorRepository.findAllById(colorIds);
        if (colors.size() != colorIds.size()) {
            throw new ValidationException("One or more color are invalid");
        }

        ColorGroupDto group = colorGroupService.findDtoById(createDto.groupId())
                .orElseThrow(() -> new ValidationException("Invalid groupId: " + createDto.groupId()));
    }
}
