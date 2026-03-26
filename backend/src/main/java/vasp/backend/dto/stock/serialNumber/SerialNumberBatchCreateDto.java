package vasp.backend.dto.stock.serialNumber;


import java.util.List;
import java.util.UUID;

public record SerialNumberBatchCreateDto(List<String> serialNumbers, UUID stockId) {
}
