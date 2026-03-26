package vasp.backend.sandbox;

import com.github.javafaker.Faker;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import vasp.backend.dto.warehouse.WarehouseCreateDto;
import vasp.backend.entities.stock.*;
import vasp.backend.enums.WarehouseEnum;
import vasp.backend.enums.WarehouseType;
import vasp.backend.repositories.WarehouseRepository;
import vasp.backend.service.WarehouseService;

import java.math.BigDecimal;
import java.util.*;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockWarehouseDataSeeder {

    private final WarehouseService warehouseService;
    private final WarehouseRepository warehouseRepository;

    @Transactional
    public Map<String, Object> seedSimpleWarehouseData(int numberOfStocks) {
        Map<String, Object> result = new HashMap<>();
        Logger log = LoggerFactory.getLogger(getClass());

        try {

            // STOCK MAIN GROUP

            for (int i = 0; i < numberOfStocks; i++) {

                Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());

                Warehouse warehouse = new Warehouse();
                warehouse.setWarehouseEnum(WarehouseEnum.CONTINUE);
                warehouse.setName(faker.name().firstName());
                warehouse.setAddress(faker.address().fullAddress());
                warehouse.setAddress(faker.address().fullAddress());
                warehouse.setLatitude(faker.beer().name());
                warehouse.setLongitude(faker.beer().name());
                warehouse.setTelNumber(faker.phoneNumber().phoneNumber());

                var dto = WarehouseCreateDto.fromEntity(warehouse);

                warehouseService.save(dto);
            }
        } catch (Exception e) {
            log.error("Failed to seed simple Warehouse data: {}", e.getMessage(), e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        return result;
    }

    public void seedWarehouses() {
        try {
            if (warehouseRepository.count() == 0) {

                //MAIN
                Warehouse warehouse1 = new Warehouse();
                warehouse1.setName("Main Warehouse 1");
                warehouse1.setWarehouseEnum(WarehouseEnum.CONTINUE);
                warehouse1.setAddress("");
                warehouse1.setLatitude("");
                warehouse1.setLongitude("");
                warehouse1.setTelNumber("");
                warehouse1.setTotalArea(BigDecimal.valueOf(50));
                warehouse1.setTotalVolume(BigDecimal.valueOf(50));
                warehouse1.setType(WarehouseType.MAIN);

                Warehouse warehouse2 = new Warehouse();
                warehouse2.setName("Main Warehouse 2");
                warehouse2.setWarehouseEnum(WarehouseEnum.CONTINUE);
                warehouse2.setAddress("");
                warehouse2.setLatitude("");
                warehouse2.setLongitude("");
                warehouse2.setTelNumber("");
                warehouse2.setTotalArea(BigDecimal.valueOf(50));
                warehouse2.setTotalVolume(BigDecimal.valueOf(50));
                warehouse2.setType(WarehouseType.MAIN);

                //BRACH
                Warehouse warehouse3 = new Warehouse();
                warehouse3.setName("Branch Warehouse 1");
                warehouse3.setWarehouseEnum(WarehouseEnum.CONTINUE);
                warehouse3.setAddress("");
                warehouse3.setLatitude("");
                warehouse3.setLongitude("");
                warehouse3.setTelNumber("");
                warehouse3.setTotalArea(BigDecimal.valueOf(50));
                warehouse3.setTotalVolume(BigDecimal.valueOf(50));
                warehouse3.setType(WarehouseType.BRANCH);

                //Transfer
                Warehouse warehouse4 = new Warehouse();
                warehouse4.setName("Transport Warehouse 1");
                warehouse4.setWarehouseEnum(WarehouseEnum.CONTINUE);
                warehouse4.setAddress("");
                warehouse4.setLatitude("");
                warehouse4.setLongitude("");
                warehouse4.setTelNumber("");
                warehouse4.setTotalArea(BigDecimal.valueOf(50));
                warehouse4.setTotalVolume(BigDecimal.valueOf(50));
                warehouse4.setType(WarehouseType.TRANSPORT);

                Warehouse warehouse5 = new Warehouse();
                warehouse5.setName("Transport Warehouse 2");
                warehouse5.setWarehouseEnum(WarehouseEnum.CONTINUE);
                warehouse5.setAddress("");
                warehouse5.setLatitude("");
                warehouse5.setLongitude("");
                warehouse5.setTelNumber("");
                warehouse5.setTotalArea(BigDecimal.valueOf(50));
                warehouse5.setTotalVolume(BigDecimal.valueOf(50));
                warehouse5.setType(WarehouseType.TRANSPORT);


                warehouseRepository.saveAll(List.of(warehouse1, warehouse2, warehouse3, warehouse4, warehouse5));

                log.info("Default currencies seeded successfully.");
            }
        } catch (Exception e) {
            log.error("Error seeding default currencies: {}", e.getMessage());
        }
    }
}
