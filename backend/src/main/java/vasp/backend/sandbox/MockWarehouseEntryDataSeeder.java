package vasp.backend.sandbox;

import com.github.javafaker.Faker;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.jetbrains.annotations.NotNull;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryCreateDto;
import vasp.backend.dto.movement.warehouseEntry.WarehouseEntryDetailsCreateDto;
import vasp.backend.entities.movement.MovementGroup;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.entities.stock.color.ColorGroupDetail;
import vasp.backend.entities.stock.size.SizeGroupDetail;
import vasp.backend.repositories.MovementGroupRepository;
import vasp.backend.repositories.StockRepository;
import vasp.backend.repositories.WarehouseRepository;
import vasp.backend.repositories.stock.color.ColorGroupDetailRepository;
import vasp.backend.repositories.stock.size.SizeGroupDetailRepository;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.movement.WarehouseEntryService;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockWarehouseEntryDataSeeder {

    private final WarehouseService warehouseService;
    private final WarehouseRepository warehouseRepository;
    private final StockRepository stockRepository;
    private final ColorGroupDetailRepository colorGroupDetailRepository;
    private final SizeGroupDetailRepository sizeGroupDetailRepository;
    private final WarehouseEntryService warehouseEntryService;
    private final MovementGroupRepository movementGroupRepository;

    @Transactional
    public Map<String, Object> seedSimpleWarehouseEntryData(int numberOfStocks,int colorCount) {
        Map<String, Object> result = new HashMap<>();
        Logger log = LoggerFactory.getLogger(getClass());

        try {
            // Faker
            Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());

            List<WarehouseEntryDetailsCreateDto> listLines = getWarehouseEntryDetailsCreateDtos(numberOfStocks,colorCount);

            LocalDate docDate = LocalDate.parse("2025-10-20", DateTimeFormatter.ofPattern("yyyy-MM-dd"));
            LocalDate docExternalDate = LocalDate.parse("2025-10-20", DateTimeFormatter.ofPattern("yyyy-MM-dd"));
            String docSerial = faker.lorem().characters(4);
            String docExternal = faker.lorem().characters(8);
            Optional<MovementGroup> movementGroup =  movementGroupRepository.findRandomMovement();

            MovementGroup movementGroup1 = null;

            if(movementGroup.isPresent()) {
                movementGroup1 = movementGroup.get();
            }

            WarehouseEntryCreateDto we = new WarehouseEntryCreateDto(
                    docDate,
                    docSerial,
                    docExternal,
                    docExternalDate,
                    movementGroup1 != null ? movementGroup1.getId() : null,
                    movementGroup1 != null ? movementGroup1.getId() : null,
                    movementGroup1 != null ? movementGroup1.getId() : null,
                    listLines
            );

             warehouseEntryService.create(we);


        } catch (Exception e) {
            log.error("Failed to seed simple Warehouse data: {}", e.getMessage(), e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        return result;
    }

    @NotNull
    private List<WarehouseEntryDetailsCreateDto> getWarehouseEntryDetailsCreateDtos(int numberOfStocks,int colorCount) {
        List<WarehouseEntryDetailsCreateDto> listLines = new ArrayList<>();

        for (int i = 1; i <= numberOfStocks; i++) {

            Optional<Warehouse> warehouse = warehouseRepository.findRandomWarehouse();

            if (warehouse.isEmpty()) {
                throw new RuntimeException("Warehouse not found");
            }

            Optional<Stock> randomOneStock  = stockRepository.findRandomStock();

            if(randomOneStock.isPresent()) {
                Stock stock = randomOneStock.get();
                //Color && Size list
                List<PartialColorCreateDto> colorCreateDtoList = new ArrayList<>();
                List<PartialSizeCreateDto> sizeCreateDtoList = new ArrayList<>();
                //Get first color Group
                List<ColorGroupDetail> colorGroupDetail =  colorGroupDetailRepository.getFirsByColorGroup_Id(randomOneStock.get().getColorGroup().getId());
                //Get first size Group
                List<SizeGroupDetail> sizeGroupDetail =  sizeGroupDetailRepository.getFirstBySizeGroup_Id((randomOneStock.get().getSizeGroup().getId()));
                //add colors to list
                colorCreateDtoList.add(new PartialColorCreateDto(colorGroupDetail.getFirst().getColor().getId(),BigDecimal.ONE ));
                //add sizes to list
                sizeCreateDtoList.add(new PartialSizeCreateDto(sizeGroupDetail.getFirst().getSize().getId(),BigDecimal.ONE));
                //line dtos
                WarehouseEntryDetailsCreateDto lines = new WarehouseEntryDetailsCreateDto(
                        i,
                        randomOneStock.get().getId(),
                        warehouse.get().getId(),
                        BigDecimal.ONE,
                        stock.getUnits().getFirst().getId(),
                        BigDecimal.ONE,
                        BigDecimal.ONE,
                        BigDecimal.ONE,
                        null,
                        null,
                        null,
                        "description",
                        null,
                        colorCreateDtoList,
                        sizeCreateDtoList
                    );
                listLines.add(lines);
            }
        }
        return listLines;
    }
}
