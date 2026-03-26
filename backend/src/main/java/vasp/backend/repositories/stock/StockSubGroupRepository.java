package vasp.backend.repositories.stock;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.StockSubGroup;
import vasp.backend.repositories.security.BaseRepository;

import java.util.UUID;

@Repository
public interface StockSubGroupRepository extends BaseRepository<StockSubGroup> {

    boolean existsByNameIgnoreCase(String name);

    boolean existsByNameAndMainGroup_Id(String name, UUID mainGroupId);

    boolean existsByMainGroupIdAndId(UUID mainGroupId, UUID id);
}
