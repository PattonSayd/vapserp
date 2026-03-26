package vasp.backend.validator.stock.serialNumber;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.stock.serialNumber.SerialNumberCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.stock.StockService;
import vasp.backend.service.stock.serialNumbers.SerialNumberService;
import vasp.backend.validator.Validator;

@Slf4j
@Component
public class SerialNumberValidatorImpl implements Validator<SerialNumberCreateDto> {
    private final StockService stockService;
    private final SerialNumberService serialNumberService;

    public SerialNumberValidatorImpl(StockService stockService, SerialNumberService serialNumberService) {
        this.stockService = stockService;
        this.serialNumberService = serialNumberService;
    }

    @Override
    public void validate(SerialNumberCreateDto dto) {
        if (dto.serialNumber() == null || dto.serialNumber().isBlank()) {
            throw new GeneralValidationException("Serial number cannot be null or blank");
        }
        if (dto.serialNumber().length() > 40) {
            throw new GeneralValidationException("Serial numbers cannot exceed 40 characters in length.");
        }
        if (!dto.serialNumber().matches("^[a-zA-Z0-9-]+$")) {
            throw new GeneralValidationException("Serial numbers can only contain alphanumeric characters and hyphens.");
        }
        if (dto.stockId() == null) {
            throw new GeneralValidationException("Stock ID cannot be null");
        }
        if (serialNumberService.existsBySerial(dto.serialNumber())) {
            throw new AlreadyExistsException("Serial number already exists: " + dto.serialNumber());
        }
        if (!stockService.existsById(dto.stockId())) {
            throw new NotFoundException("Stock not found with ID: " + dto.stockId());
        }
    }
}
