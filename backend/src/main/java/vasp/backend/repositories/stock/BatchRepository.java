package vasp.backend.repositories.stock;


import org.springframework.stereotype.Repository;
import vasp.backend.entities.batch.Batch;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface BatchRepository extends BaseRepository<Batch> {

    boolean existsByCode(String code);

}
