package vasp.backend.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.currency.CurrencyRateHistoryDto;
import vasp.backend.entities.CurrencyRateHistory;
import vasp.backend.repositories.CurrencyRateHistoryRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

@Service
public class CurrencyRateHistoryService extends BaseService<CurrencyRateHistory, CurrencyRateHistoryRepository> {
    private static final String businessOperation = "CURRENCY_RATE_HISTORY";

    public CurrencyRateHistoryService(CurrencyRateHistoryRepository repository, PrivilegeService privilegeService, UserService userService) {
        super(repository, privilegeService, userService);
    }

    @Transactional(readOnly = true)
    public Page<CurrencyRateHistoryDto> getHistory(String currencyCode, Pageable pageable) {
        return repository
                .findByCurrencyCodeOrderByDateDesc(currencyCode, pageable)
                .map(CurrencyRateHistoryDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Page<CurrencyRateHistoryDto> getLastChanges(String currencyCode, int limit) {
        Pageable pageable = PageRequest.of(0, limit);
        return repository
                .findByCurrencyCodeOrderByDateDesc(currencyCode, pageable)
                .map(CurrencyRateHistoryDto::fromEntity);
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }
}
