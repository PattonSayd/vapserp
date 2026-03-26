package vasp.backend.validator.stock.size;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.size.SizeGroupDetailCreateDto;
import vasp.backend.dto.stock.size.SizeGroupDto;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.repositories.stock.size.SizeRepository;
import vasp.backend.service.stock.size.SizeGroupDetailService;
import vasp.backend.service.stock.size.SizeGroupService;

import java.util.List;
import java.util.UUID;

@Slf4j
@Component
public class SizeGroupDetailValidatorImpl implements SizeGroupDetailValidator {

    private final SizeRepository sizeRepository;
    private final SizeGroupService sizeGroupService;

    public SizeGroupDetailValidatorImpl(SizeRepository sizeRepository, SizeGroupService sizeGroupService) {
        this.sizeRepository = sizeRepository;
        this.sizeGroupService = sizeGroupService;
    }


    @Override
    public void validate(SizeGroupDetailCreateDto createDto) {

        List<UUID> sizeIds = createDto.sizeIds();

        //Check unique sizeIds
        var uniqueSizeIds = new java.util.HashSet<>(sizeIds);
        if (uniqueSizeIds.size() != sizeIds.size()) {
            throw new ValidationException("Duplicate sizeIds in request");
        }

        //Check existence of sizeIds
        List<Size> sizes = sizeRepository.findAllById(sizeIds);
        if (sizes.size() != sizeIds.size()) {
            throw new ValidationException("One or more sizeIds are invalid");
        }

        SizeGroupDto group = sizeGroupService.findDtoById(createDto.groupId())
                .orElseThrow(() -> new ValidationException("Invalid groupId: " + createDto.groupId()));
    }
}
