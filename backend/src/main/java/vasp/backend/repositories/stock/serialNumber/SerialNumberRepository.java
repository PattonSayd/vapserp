package vasp.backend.repositories.stock.serialNumber;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.serialNumber.SerialNumber;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface SerialNumberRepository extends BaseRepository<SerialNumber> {
    boolean existsBySerial(String serial);

    List<SerialNumber> findByStockId(UUID stockId);

    Optional<SerialNumber> findBySerial(String serial);

    Optional<SerialNumber> findBySerialAndStockId(String serialNumber, UUID id);
    
    List<SerialNumber> findBySerialIn(List<String> serialNumbers);
}
