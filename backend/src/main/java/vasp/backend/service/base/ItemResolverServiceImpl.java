package vasp.backend.service.base;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import vasp.backend.dto.common.NameIdCode;
import vasp.backend.enums.purchasing.ItemtypeEnum;
import vasp.backend.repositories.StockRepository;
import vasp.backend.repositories.expense.ExpenseRepository;
import vasp.backend.repositories.productService.ServiceItemRepository;
import vasp.backend.repositories.purchasing.FixedAssetRepository;

import java.util.UUID;

@Service
@RequiredArgsConstructor
public class ItemResolverServiceImpl implements ItemResolverService {

    private final StockRepository stockRepository;
    private final ExpenseRepository expenseRepository;
    private final ServiceItemRepository serviceItemRepository;
    private final FixedAssetRepository fixedAssetRepository;

    @Override
    public NameIdCode resolve(ItemtypeEnum type, UUID itemId) {

        return switch (type) {
            case STOCK -> stockRepository.findById(itemId)
                    .map(s -> new NameIdCode(s.getId(), s.getName(), s.getCode()))
                    .orElse(null);

            case EXPENSE -> expenseRepository.findById(itemId)
                    .map(e -> new NameIdCode(e.getId(), e.getName(), e.getCode()))
                    .orElse(null);

            case SERVICE -> serviceItemRepository.findById(itemId)
                    .map(s -> new NameIdCode(s.getId(), s.getName(), s.getCode()))
                    .orElse(null);

            case FIXED_ASSET -> fixedAssetRepository.findById(itemId)
                    .map(s-> new NameIdCode(s.getId(), s.getName(), s.getCode()))
                    .orElse(null);
        };
    }
}
