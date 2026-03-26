package vasp.backend.repositories.productService;

import vasp.backend.entities.productService.ServiceItem;
import vasp.backend.repositories.security.BaseRepository;

public interface ServiceItemRepository extends BaseRepository<ServiceItem> {
    boolean existsByCode(String code);
}
