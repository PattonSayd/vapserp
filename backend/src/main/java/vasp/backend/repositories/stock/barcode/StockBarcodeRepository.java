package vasp.backend.repositories.stock.barcode;

import org.springframework.stereotype.Repository;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.repositories.security.BaseRepository;

@Repository
public interface StockBarcodeRepository  extends BaseRepository<StockBarcode> {

    boolean existsByBarcode(String barcode);
}
