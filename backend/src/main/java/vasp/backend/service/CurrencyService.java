package vasp.backend.service;

import jakarta.validation.constraints.Size;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import vasp.backend.dto.currency.CurrencyCreateDto;
import vasp.backend.dto.currency.CurrencyDto;
import vasp.backend.dto.currency.CurrencyUpdateDto;
import vasp.backend.entities.Currency;
import vasp.backend.entities.CurrencyRateHistory;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.CurrencyRateHistoryRepository;
import vasp.backend.repositories.CurrencyRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import java.math.BigDecimal;
import java.net.URL;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class CurrencyService extends BaseService<Currency, CurrencyRepository> {
    private static final String businessOperation = ModuleItemEnum.PRODUCT_DEFINITION_CARD.name();

    private final CurrencyRateHistoryRepository currencyRateHistoryRepository;

    public CurrencyService(
            CurrencyRepository repository,
            PrivilegeService privilegeService,
            UserService userService, CurrencyRateHistoryRepository currencyRateHistoryRepository) {
        super(repository, privilegeService, userService);
        this.currencyRateHistoryRepository = currencyRateHistoryRepository;
    }

    //-------------------------------Read ------------------------------------------------

    @Transactional(readOnly = true)
    public Page<CurrencyDto> getAll(Specification<Currency> searchSpecification, Pageable pageable) {
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return findAllSecuredPage(searchSpecification, pageable).map(CurrencyDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public Optional<CurrencyDto> findDtoById(UUID id) {
        // The Hibernate Filter will automatically return empty if the user has no access.
        return repository.findById(id).map(CurrencyDto::fromEntity);
    }

    //---------------------------Action------------------------------------------------------

    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public CurrencyDto save(CurrencyCreateDto currency) {
        Currency newCurrency = new Currency();
        newCurrency.setName(currency.name());
        newCurrency.setCode(currency.code());
        newCurrency.setSymbol(currency.symbol());
        newCurrency.setExchangeRateToBase(currency.exchangeRateToBase());
        var saved = saveWithCreatePrivilege(businessOperation, newCurrency);

        // First record
        CurrencyRateHistory h = new CurrencyRateHistory();
        h.setCurrency(saved);
        h.setRate(saved.getExchangeRateToBase());
        h.setDate(LocalDateTime.now());
        currencyRateHistoryRepository.save(h);

        return CurrencyDto.fromEntity(saved);
    }

    @Transactional
    public void update(UUID id, CurrencyUpdateDto updateDto) {
        Currency current = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Currency group not found: " + id));

        updateDto.exchangeRateToBase().ifPresent(newRate -> saveRateHistoryIfChanged(current, newRate));

        JsonNullableUtils.changeIfPresent(updateDto.code(), current::setCode);
        JsonNullableUtils.changeIfPresent(updateDto.name(), current::setName);
        JsonNullableUtils.changeIfPresent(updateDto.symbol(), current::setSymbol);
        JsonNullableUtils.changeIfPresent(updateDto.exchangeRateToBase(), current::setExchangeRateToBase);

        repository.save(current);
    }

    public void importCurrencies(String dateStr) {
        try {
            // if dateStr null or empty get current date
            LocalDate date = (dateStr == null || dateStr.isEmpty())
                    ? LocalDate.now()
                    : LocalDate.parse(dateStr, DateTimeFormatter.ofPattern("dd.MM.yyyy"));

            String formattedDate = date.format(DateTimeFormatter.ofPattern("dd.MM.yyyy"));
            String url = "https://www.cbar.az/currencies/" + formattedDate + ".xml";

            // parse XML
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document doc = builder.parse(new URL(url).openStream());
            doc.getDocumentElement().normalize();

            NodeList valuteNodes = doc.getElementsByTagName("Valute");
            List<Currency> savedCurrencies = new ArrayList<>();

            for (int i = 0; i < valuteNodes.getLength(); i++) {
                Node node = valuteNodes.item(i);
                if (node.getNodeType() == Node.ELEMENT_NODE) {
                    Element element = (Element) node;

                    String code = element.getAttribute("Code");
                    String name = element.getElementsByTagName("Name").item(0).getTextContent();
                    String valueStr = element.getElementsByTagName("Value").item(0).getTextContent();

                    BigDecimal value = new BigDecimal(valueStr);

                    // if exist update
                    Currency currency = repository.findByCode(code)
                            .orElseGet(Currency::new);

                    // history check
                    if (currency.getId() != null) {
                        saveRateHistoryIfChanged(currency, value);
                    }

                    currency.setCode(code);
                    currency.setName(name);
                    currency.setExchangeRateToBase(value);

                    savedCurrencies.add(currency);
                }
            }

            repository.saveAll(savedCurrencies);
        } catch (Exception e) {
            throw new RuntimeException("Error importing currencies: " + e.getMessage(), e);
        }
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsCurrencyById(UUID uuid) {
        return repository.existsById(uuid);
    }

    public boolean existsByCode(@Size(min = 3, max = 3) String code) {
        return repository.existsByCode(code);
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }

    private void saveRateHistoryIfChanged(Currency currency, BigDecimal newRate) {
        BigDecimal oldRate = currency.getExchangeRateToBase();

        if (oldRate != null && newRate != null && oldRate.compareTo(newRate) != 0) {
            CurrencyRateHistory history = new CurrencyRateHistory();
            history.setCurrency(currency);
            history.setRate(oldRate);
            history.setDate(LocalDateTime.now());

            currencyRateHistoryRepository.save(history);
        }
    }
}
