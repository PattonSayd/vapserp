package vasp.backend.repositories.stock.size;

import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.size.SizeGroupDetail;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.UUID;

@Repository
public interface SizeGroupDetailRepository extends BaseRepository<SizeGroupDetail> {

    List<SizeGroupDetail> findBySizeGroup_Id(UUID sizeGroupId);

    List<SizeGroupDetail> getFirstBySizeGroup_Id(UUID sizeGroupId);

    @Query("""
           SELECT sgd.size.id
           FROM SizeGroupDetail sgd
           WHERE sgd.sizeGroup.id = :groupId
             AND sgd.size.id IN :sizeIds
           """)
    List<UUID> findExistingSizeIdsInGroup(UUID groupId, List<UUID> sizeIds);
}
