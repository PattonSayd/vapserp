package vasp.backend.service.stock.color;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityNotFoundException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.data.util.Pair;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.stock.color.ColorGroupDetailCreateDto;
import vasp.backend.dto.stock.color.ColorGroupDetailDto;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.entities.stock.color.ColorGroupDetail;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.repositories.stock.color.ColorGroupDetailRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.validator.stock.color.ColorGroupDetailValidationImpl;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
@Transactional
@Slf4j
public class ColorGroupDetailService extends BaseService<ColorGroupDetail, ColorGroupDetailRepository> {

    private static final String businessOperation = ModuleItemEnum.COLOR_GROUP_DETAILS_CARD.name();
    private final ColorGroupDetailValidationImpl colorGroupDetailValidation;
    private final ColorGroupDetailRepository repository;
    private final EntityManager entityManager;

    public ColorGroupDetailService(ColorGroupDetailRepository repository,
                                   EntityManager entityManager,
                                   PrivilegeService privilegeService,
                                   UserService userService,
                                   ColorGroupDetailValidationImpl colorGroupDetailValidation
    ) {
        super(repository, privilegeService, userService);
        this.repository = repository;
        this.entityManager = entityManager;
        this.colorGroupDetailValidation = colorGroupDetailValidation;
    }

    /*  ------------------------------- Read ---------------------------------- */
    @Transactional(readOnly = true)
    public Page<ColorGroupDetailDto> getAll(Specification<ColorGroupDetail> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable)
                 .map(res-> ColorGroupDetailDto.fromEntity(res,null));
    }

    @Transactional(readOnly = true)
    public Optional<ColorGroupDetailDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(res-> ColorGroupDetailDto.fromEntity(res,null));
    }

    /**
     * @return Color Group Details with color list
     */
    @Transactional(readOnly = true)
    public ColorGroupDetailDto findByColorGroupId(UUID groupId) {
        //Find Color Group Details by Group ID
        List<ColorGroupDetail> details =  repository.findByColorGroup_Id(groupId);

        if (details.isEmpty()) {
            throw new EntityNotFoundException("Color group not found: " + groupId);
        }
        //map result to -> {id,name}
        List<NamedRef> colors = details.stream()
                .map(ColorGroupDetail::getColor)
                .map(res->{
                    return new NamedRef(res.getId(),res.getName());
                })
                .toList();

        return ColorGroupDetailDto.fromEntity(details.getFirst(),colors);
    }

    /* ------------------------------- Actions -------------------------------- */

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }


    @Transactional
    public ColorGroupDetailDto save(ColorGroupDetailCreateDto createDto) {
        /// Validate
        colorGroupDetailValidation.validate(createDto);
        //Check Already Exists
        Pair<Boolean, UUID> existResult = checkByColorAndGroup(createDto);
        //Validate existence
        if (existResult.getFirst()) {
            log.error("ColorGroupDetail with colorId '{}' and groupId '{}' already exists", existResult.getSecond(), createDto.groupId());
            throw new AlreadyExistsException("Color Group Detail with colorId '" + existResult.getSecond()
                    + "' and groupId '" + createDto.groupId() + "' already exists");
        }


        List<ColorGroupDetail> result = new ArrayList<>();
        for (UUID colorId : createDto.colorIds()) {
            ColorGroupDetail s = new ColorGroupDetail();
            s.setColorGroup(entityManager.getReference(ColorGroup.class, createDto.groupId()));
            s.setColor(entityManager.getReference(Color.class, colorId));
            var saved = saveWithCreatePrivilege(businessOperation, s);
            result.add(saved);
        }
        return ColorGroupDetailDto.fromEntity(result.getFirst(),null);
    }


    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }


    @Transactional
    public ColorGroupDetailDto update(UUID id, ColorGroupDetailCreateDto incoming) {
        return updateWithPrivilege(businessOperation, id, existing -> {
            existing.setColorGroup(ref(ColorGroup.class,incoming.groupId()));

        }).map(res-> ColorGroupDetailDto.fromEntity(res,null))
                .orElseThrow(() -> new IllegalArgumentException("Color not found: " + id));
    }

    /* -----------------------------BUSINESS OPERATION -------------------------------- */

    public Pair<Boolean, UUID> checkByColorAndGroup(ColorGroupDetailCreateDto createDto) {
        List<UUID> colorIds = createDto.colorIds();
        for (UUID colorId : colorIds) {
            boolean exist = repository.existsBycolorGroupIdAndColorId(createDto.groupId(), colorId);
            if (exist) {
                return Pair.of(true, colorId);
            }
        }
        return Pair.of(false,UUID.fromString("00000000-0000-0000-0000-000000000000"));
    }
    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
