package vasp.backend.repositories.stock.color;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.color.ColorGroupDetail;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.UUID;


@Repository
public interface ColorGroupDetailRepository extends BaseRepository<ColorGroupDetail> {

    boolean existsBycolorGroupIdAndColorId(UUID colorGroupId, UUID colorId);


    List<ColorGroupDetail> findByColorGroup_Id(UUID colorGroupId);

    ColorGroupDetail getFirstById(UUID id);

    List<ColorGroupDetail> getFirsByColorGroup_Id(UUID colorGroupId);
}