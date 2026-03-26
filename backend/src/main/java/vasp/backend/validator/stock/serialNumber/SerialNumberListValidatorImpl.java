package vasp.backend.validator.stock.serialNumber;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.serialNumber.SerialNumberBatchCreateDto;
import vasp.backend.entities.stock.serialNumber.SerialNumber;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.serialNumbers.SerialNumberService;
import vasp.backend.validator.Validator;

import java.util.List;

@Slf4j
@Component
public class SerialNumberListValidatorImpl implements Validator<SerialNumberBatchCreateDto> {
    private final StockService stockService;
    private final SerialNumberService serialNumberService;

    public SerialNumberListValidatorImpl(StockService stockService, SerialNumberService serialNumberService) {
        this.stockService = stockService;
        this.serialNumberService = serialNumberService;
    }


    @Override
    public void validate(SerialNumberBatchCreateDto dto) {

        if (dto.serialNumbers() == null || dto.serialNumbers().isEmpty()) {
            throw new GeneralValidationException("Serial number list cannot be null or empty.");
        }

        if (dto.stockId() == null) {
            throw new GeneralValidationException("Stock ID cannot be null.");
        }

        if (dto.serialNumbers().stream().anyMatch(sn -> sn == null || sn.trim().isEmpty())) {
            throw new GeneralValidationException("Serial numbers cannot contain null or empty values.");
        }

        if (dto.serialNumbers().size() != dto.serialNumbers().stream().distinct().count()) {
            throw new GeneralValidationException("Serial numbers must be unique within the batch.");
        }

        if (dto.serialNumbers().stream().anyMatch(sn -> sn.length() > 40)) {
            throw new GeneralValidationException("Serial numbers cannot exceed 40 characters in length.");
        }

        if (dto.serialNumbers().stream().anyMatch(sn -> !sn.matches("^[a-zA-Z0-9-]+$"))) {
            throw new GeneralValidationException("Serial numbers can only contain alphanumeric characters and hyphens.");
        }

        if (dto.serialNumbers().size() > 1000) {
            throw new GeneralValidationException("Cannot create more than 1000 serial numbers in a single batch.");
        }

        if (dto.serialNumbers().stream().anyMatch(sn -> sn.contains(" "))) {
            throw new GeneralValidationException("Serial numbers cannot contain spaces.");
        }

        if (dto.serialNumbers().stream().anyMatch(sn -> sn.startsWith("-") || sn.endsWith("-"))) {
            throw new GeneralValidationException("Serial numbers cannot start or end with a hyphen.");
        }

        if (!stockService.existsById(dto.stockId())) {
            throw new NotFoundException("Stock not found with ID: " + dto.stockId());
        }

        if (!dto.serialNumbers().isEmpty()) {
            List<SerialNumber> existSerials = serialNumberService.findBySerialIn(dto.serialNumbers());
            if (!existSerials.isEmpty()) {
                StringBuilder existingSerials = new StringBuilder();
                for (SerialNumber sn : existSerials) {
                    existingSerials.append(sn.getSerial()).append(", ");
                }
                // Remove trailing comma and space
                if (existingSerials.length() > 2) {
                    existingSerials.setLength(existingSerials.length() - 2);
                }
                throw new GeneralValidationException("The following serial numbers already exist: " + existingSerials);
            }
        }

    }
}
