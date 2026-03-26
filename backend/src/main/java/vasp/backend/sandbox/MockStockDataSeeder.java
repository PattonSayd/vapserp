package vasp.backend.sandbox;

import com.github.javafaker.Faker;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import vasp.backend.dto.stock.size.SizeGroupDetailCreateDto;
import vasp.backend.entities.stock.*;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.entities.stock.color.ColorGroupDetail;
import vasp.backend.entities.stock.serialNumber.SerialNumber;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.enums.BarcodeTypes;
import vasp.backend.enums.UnitTypeEnum;
import vasp.backend.enums.stock.ProductType;
import vasp.backend.repositories.StockMainGroupRepository;
import vasp.backend.repositories.StockRepository;
import vasp.backend.repositories.stock.*;
import vasp.backend.repositories.stock.barcode.StockBarcodeRepository;
import vasp.backend.repositories.stock.color.ColorGroupDetailRepository;
import vasp.backend.repositories.stock.color.ColorGroupRepository;
import vasp.backend.repositories.stock.color.ColorRepository;
import vasp.backend.repositories.stock.serialNumber.SerialNumberRepository;
import vasp.backend.repositories.stock.size.SizeGroupRepository;
import vasp.backend.repositories.stock.size.SizeRepository;
import vasp.backend.repositories.stock.unit.StockUnitRepository;
import vasp.backend.repositories.stock.unit.UnitRepository;
import vasp.backend.service.security.UserService;
import vasp.backend.service.stock.color.ColorService;
import vasp.backend.service.stock.size.SizeGroupDetailService;
import vasp.backend.service.stock.size.SizeGroupService;
import vasp.backend.service.stock.size.SizeService;

import java.math.BigDecimal;
import java.util.*;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockStockDataSeeder {

    private final StockMainGroupRepository stockMainGroupRepository;
    private final StockRepository stockRepository;
    private final StockSubGroupRepository stockSubGroupRepository;
    private final StockGroupRepository stockGroupRepository;
    private final ManufacturerRepository manufacturerRepository;
    private final ColorRepository colorRepository;
    private final ColorGroupRepository colorGroupRepository;
    private final ColorGroupDetailRepository colorGroupDetailRepository;
    private final SizeRepository sizeRepository;
    private final SizeGroupDetailService sizeGroupDetailService;
    private final SizeGroupRepository sizeGroupRepository;
    private final UnitRepository unitRepository;
    private final StockUnitRepository stockUnitRepository;
    private final StockCategoryRepository stockCategoryRepository;
    private final StockBarcodeRepository stockBarcodeRepository;
    private final StockBrandRepository stockBrandRepository;
    private final SerialNumberRepository serialNumberRepository;

    /**
     * Seeds very simple stock data: one main group and a couple of stocks.
     */

    @Transactional
    public Map<String, Object> seedSimpleStockData(int numberOfStocks) {
        Map<String, Object> result = new HashMap<>();
        Logger log = LoggerFactory.getLogger(getClass());

        try {
            Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
            // STOCK MAIN GROUP
            StockMainGroup mainGroup = createMainGroup(faker.commerce().department());
            // STOCK SUB
            Faker faker1 = new Faker(new Locale.Builder().setLanguage("tr").build());
            // STOCK SUB
            StockSubGroup subGroup = createSubGroup(faker1.commerce().department(), mainGroup);
            //Size GROUP
            SizeGroup sizeGroup = createSizeGroup();
            //Color GROUP
            ColorGroup colorGroup = createColorGroup();
            //Manufacturers
            Manufacturer manufacturer = createManufacturer(faker.company().name());
            // Create a stock group
            //  StockGroup stockGroup =  createStockGroup(faker.commerce().department() + " Items");
            // Create a stock category
            StockCategory stockCategory = generateCategories(faker.beer().name() + " Category");
            /// Brand
            StockBrand stockBrand = generateBrand(faker);

            // Generate multiple stock entries
            List<String> names = new ArrayList<>();
            for (int i = 0; i < numberOfStocks; i++) {
                Stock stock = new Stock();
                stock.setCode(faker.code().ean8()); // Generates realistic product codes (e.g., "12345678")
                stock.setName(faker.commerce().productName());
                stock.setForeignName(faker.commerce().productName() + " eng");
                stock.setShortName(faker.commerce().productName().substring(10));
                stock.setMainGroup(mainGroup);
                stock.setSubGroup(subGroup);
                stock.setManufacturer(manufacturer);
                stock.setType(ProductType.INVOICE_PRODUCT);
                stock.setColorGroup(colorGroup);
                stock.setSizeGroup(sizeGroup);
                stock.setCategory(stockCategory);
                stock.setBrand(stockBrand);
                stock = stockRepository.save(stock);

                generateTheUnits(stock);
                generateSerialNumbers(stock);

                names.add(stock.getName());
            }
            // Populate result map
            result.put("mainGroup Id:", mainGroup.getId());
            result.put("mainGroup Name:", mainGroup.getName());
            result.put("sub group Id:", subGroup.getId());
            result.put("sub group Name:", subGroup.getName());
            result.put("stock names", names);
            result.put("success", true);
        } catch (Exception e) {
            log.error("Failed to seed simple stock data: {}", e.getMessage(), e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        return result;
    }

    private void generateSerialNumbers(Stock stock) {
        for (int j = 0; j < 5; j++) {
            SerialNumber serialNumber = new SerialNumber();
            serialNumber.setSerial("SN-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
            serialNumber.setStock(stock);
            serialNumberRepository.save(serialNumber);
        }
    }


    /// ---------------------------------------------------
    ///--------- Helper methods to create entities --------
    /// ---------------------------------------------------

    /**
     * Create Stock Category if not exists
     *
     * @param name Name of the Stock Category
     *
     * @return StockCategory entity
     */
    private StockCategory generateCategories(String name) {
        if (!stockCategoryRepository.existsByName(name)) {
            StockCategory category = new StockCategory();
            category.setName(name);
            return stockCategoryRepository.save(category);
        } else {
            return stockCategoryRepository.findByName(name);
        }
    }

    private StockBrand generateBrand(Faker faker) {

        String companyName = faker.company().name();

        StockBrand stockBrand = new StockBrand();
        stockBrand.setName(companyName);

        if (stockBrandRepository.existsByName(companyName)) {
            return stockBrandRepository.findByName(companyName);
        }

        return stockBrandRepository.save(stockBrand);
    }

    public void generateTheUnits(Stock stock) {
        Random random = new Random();
        int randomNumber = random.nextInt(4) + 1;

        for (int j = 0; j < randomNumber; j++) {
            /// Create and assign units
            Unit unit = createUnit();
            StockUnit stockUnit = createStockUnit(stock, unit);
            generateBarcodes(stock, unit);
        }
    }

    /**
     * Create Main Group if not exists
     *
     * @param name Name of the Main Group
     *
     * @return StockMainGroup entity
     */
    private StockMainGroup createMainGroup(String name) {
        StockMainGroup mainGroup = new StockMainGroup();
        mainGroup.setName(name);
        return stockMainGroupRepository.save(mainGroup);
    }

    private StockSubGroup createSubGroup(String name, StockMainGroup mainGroup) {
        StockSubGroup subGroup = new StockSubGroup();
        subGroup.setName(name);
        subGroup.setMainGroup(mainGroup);
        return stockSubGroupRepository.save(subGroup);
    }

    /**
     * Create Size Group with one size and one size group detail
     */
    private SizeGroup createSizeGroup() {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        var randomNumber = faker.number().numberBetween(1, 555);
        ///GENERATE SIZE
        String sizeName = faker.options().option("XS", "S", "M", "L", "XL", "XXL");
        Size size = null;

        if (!sizeRepository.existsByName(sizeName)) {
            Size s = new Size();
            s.setName(sizeName);
            size = sizeRepository.save(s);
        } else {
            size = sizeRepository.findByName(sizeName);
        }
        /// Size Group
        SizeGroup sizeGroup = null;
        String sizeGroupName = sizeName+ randomNumber + " GROUP";

        if (!sizeGroupRepository.existsByName(sizeGroupName)) {
            SizeGroup sgg = new SizeGroup();
            sgg.setName(sizeGroupName);
            sizeGroup = sizeGroupRepository.save(sgg);
        } else {
            sizeGroup = sizeGroupRepository.findByName(sizeGroupName);
        }


        /// SIZE GROUP DETAILS
        assert sizeGroup != null;
        sizeGroupDetailService.save(new SizeGroupDetailCreateDto(sizeGroup.getId(), List.of(size.getId())));

        return sizeGroup;
    }

    /**
     * Create Color Group with one color and one color group detail
     */
    private ColorGroup createColorGroup() {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        var randomNumber = faker.number().numberBetween(1, 555);
        //creating color
        Color color1 = new Color();
        color1.setName(faker.commerce().color() + String.valueOf(randomNumber));
        color1 = colorRepository.save(color1);
        //createing color group
        ColorGroup colorGroup = new ColorGroup();
        colorGroup.setName(color1.getName() + "  Collection");
        colorGroup = colorGroupRepository.save(colorGroup);
        //createing color group detail
        ColorGroupDetail cld = new ColorGroupDetail();
        cld.setColor(color1);
        cld.setColorGroup(colorGroup);
        colorGroupDetailRepository.save(cld);

        return colorGroup;
    }

    /**
     * Create Manufacturer if not exists
     *
     * @param name Name of the Manufacturer
     *
     * @return Manufacturer entity
     */
    private Manufacturer createManufacturer(String name) {
        Manufacturer manufacturer = new Manufacturer();
        manufacturer.setName(name);
        return manufacturerRepository.save(manufacturer);
    }

    /**
     * Create Stock Group if not exists
     *
     * @param name Name of the Stock Group
     *
     * @return StockGroup entity
     */
    private StockGroup createStockGroup(String name) {
        StockGroup stockGroup = new StockGroup();
        stockGroup.setName(name);
        return stockGroupRepository.save(stockGroup);
    }

    /**
     * Create Unit if not exists
     */
    private Unit createUnit() {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        // Randomly select a size/unit code
        String randomUnit = faker.options().option("1 pcs", "1 unit", "1 piece", "1 Edet", "Kq",
                "Qutu", "Kq", "Qutu", "Litr", "Metre", "Qalınlıq", "Hündürlük", "En", "Sm", "Mm", "Km", "Qr");

        if (unitRepository.existsByCode(randomUnit)) {
            return unitRepository.findByCode(randomUnit).getFirst();
        } else {

            Unit unit = new Unit();
            unit.setCode(randomUnit);
            unit.setUnitType(UnitTypeEnum.QUANTITY);
            return unitRepository.save(unit);
        }
    }

    /**
     * Generate Random Barcodes for Stock Unit
     */
    private void generateBarcodes(Stock stock, Unit unit) {
        Faker faker = new Faker();
        Random random = new Random();
        int randomNumber = random.nextInt(4) + 1;

        BarcodeTypes randomBarcodeType = faker.options().
                option(BarcodeTypes.ASCII
                        , BarcodeTypes.EAN8
                        , BarcodeTypes.EAN13
                        , BarcodeTypes.CODE128);

        for (int j = 0; j < randomNumber; j++) {
            /// Create and assign units
            StockBarcode barcode = new StockBarcode();
            barcode.setBarcodeType(randomBarcodeType);
            barcode.setBarcode(faker.commerce().promotionCode());
            barcode.setUnit(unit);
            barcode.setStock(stock);
            stockBarcodeRepository.save(barcode);
        }
    }

    /**
     * Create Stock Unit if not exists
     */
    private StockUnit createStockUnit(Stock stock, Unit unit) {

        if (stockUnitRepository.existsByStock_IdAndUnit_Id(stock.getId(), unit.getId())) {
            return stockUnitRepository.findByStock_IdAndUnit_Id(stock.getId(), unit.getId()).getFirst();
        } else {

            Boolean mainUnitExist = stockUnitRepository.existsByStock_IdAndMainUnit(stock.getId(), true);

            Random random = new Random();
            BigDecimal randomWeight = BigDecimal.valueOf(random.nextInt(250) + 1);
            BigDecimal randomGrossWeight = BigDecimal.valueOf(random.nextInt(250) + 1);
            BigDecimal randomCoefficient = BigDecimal.valueOf(random.nextInt(250) + 1);

            StockUnit stockUnit = new StockUnit();
            stockUnit.setStock(stock);
            stockUnit.setUnit(unit);
            stockUnit.setGrossWeight(randomGrossWeight);
            stockUnit.setMainUnit(!mainUnitExist);
            stockUnit.setNetWeight(randomWeight);
            stockUnit.setCoefficient(randomCoefficient);
            return stockUnitRepository.save(stockUnit);
        }
    }
}
