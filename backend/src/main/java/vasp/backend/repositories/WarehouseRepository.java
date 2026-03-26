package vasp.backend.repositories;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface WarehouseRepository extends BaseRepository<Warehouse> {
    boolean existsByName(String name);


    @Query(value = "SELECT * FROM warehouses ORDER BY RANDOM() LIMIT 1", nativeQuery = true)
    Optional<Warehouse> findRandomWarehouse();

}
