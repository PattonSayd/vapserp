package vasp.backend.repositories.purchasing;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.purchasing.ImportDocument;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface ImportDocumentRepository extends BaseRepository<ImportDocument> {
    boolean existsByCode(String code);
}
