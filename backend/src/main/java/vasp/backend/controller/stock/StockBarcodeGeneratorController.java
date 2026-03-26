package vasp.backend.controller.stock;

import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;

import java.util.Random;

@RestController
@RequestMapping("/api/stock/barcode-generate")
public class StockBarcodeGeneratorController {
    //region ------------------------------- Read ----------------------------------
    @GetMapping()
    public ResponseWrapper<String> getById(Integer barcodeType) {
        String barcode = generateRandomBarcode();
        return ResponseWrapper.success(barcode);
    }

    public String generateRandomBarcode() {
        Random random = new Random();
        StringBuilder barcode = new StringBuilder();
        for (int i = 0; i < 12; i++) { // 12-digit barcode
            barcode.append(random.nextInt(10));
        }
        return barcode.toString();
    }
    //endregion
}
