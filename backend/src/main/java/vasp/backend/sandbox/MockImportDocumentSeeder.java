package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.importFiles.Customs;
import vasp.backend.entities.purchasing.ImportAccountingGroup;
import vasp.backend.entities.purchasing.ImportDocument;
import vasp.backend.enums.AreaType;
import vasp.backend.enums.customer.BusinessType;
import vasp.backend.enums.customer.PartyType;
import vasp.backend.enums.purchasing.ExpenseDistributionCriteria;
import vasp.backend.repositories.AreaRepository;
import vasp.backend.repositories.customer.CustomerRepository;
import vasp.backend.repositories.purchasing.CustomsRepository;
import vasp.backend.repositories.purchasing.ImportAccountingGroupRepository;
import vasp.backend.repositories.purchasing.ImportDocumentRepository;

import java.util.List;
import java.util.Random;
import java.util.function.Supplier;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockImportDocumentSeeder {

    private static final Random RANDOM = new Random();

    private final ImportDocumentRepository importDocumentRepository;
    private final CustomerRepository customerRepository;
    private final ImportAccountingGroupRepository importAccountingGroupRepository;
    private final AreaRepository areaRepository;
    private final CustomsRepository customsRepository;

    @Transactional
    public void seedSimpleData() {
        try {
            if (importDocumentRepository.count() == 0) {

                List<Customer> customers = customerRepository.findAll();
                List<Customs> customs = customsRepository.findAll();
                List<ImportAccountingGroup> importAccountingGroups = importAccountingGroupRepository.findAll();
                List<Area> areas = areaRepository.findAll().stream()
                        .filter(a -> a.getAreaType() == AreaType.COUNTRY)
                        .collect(Collectors.toList());

                ImportDocument importDocument = new ImportDocument();

                importDocument.setName("Import Document 1");
                importDocument.setDescription("Import Document 1 description");
                importDocument.setCode("IMP1");

                importDocument.setCustomer(getRandomOrCreate(customers, () -> {
                    Customer customer = new Customer();
                    customer.setCode("CIMP-1");
                    customer.setName("Customer Import Doc 1");
                    customer.setPartyType(PartyType.BOTH);
                    customer.setBusinessType(BusinessType.BUY_SELL);
                    customer.setChainOfStores(false);
                    return customer;
                }));

                importDocument.setDepartureCountry(getRandomOrCreate(areas, () -> {
                    Area area = new Area();
                    area.setName("ImportArea 1");
                    area.setCode("IMPA1");
                    area.setDescription("Import Doc Area 1");
                    area.setAreaType(AreaType.COUNTRY);
                    return area;
                }));

                importDocument.setCustoms(getRandomOrCreate(customs, () -> {
                    Customs custom = new Customs();
                    custom.setName("Customs 1");
                    return custom;
                }));


                importDocument.setAccountingGroup(getRandomOrCreate(importAccountingGroups, () -> {
                    AccountingAccount account = new AccountingAccount();
                    account.setName("Accounting Acoount Import");

                    ImportAccountingGroup importAccountingGroup = new ImportAccountingGroup();
                    importAccountingGroup.setName("Import Accounting Group 1");
                    importAccountingGroup.setBankExpense(account);
                    importAccountingGroup.setCustomsExpense(account);
                    importAccountingGroup.setInsuranceExpense(account);
                    importAccountingGroup.setFreightExpense(account);
                    importAccountingGroup.setOtherExpense1(account);
                    importAccountingGroup.setOtherExpense2(account);
                    importAccountingGroup.setOtherExpense3(account);
                    importAccountingGroup.setOtherExpense4(account);
                    importAccountingGroup.setOtherExpense5(account);

                    return importAccountingGroup;
                }));

                importDocument.setExpenseDistributionCriteria(ExpenseDistributionCriteria.MARKET_VALUE);

                importDocumentRepository.save(importDocument);
                log.info("✅ Default ImportDocument seeded successfully.");
            } else {
                log.info("ℹ️ ImportDocument already exist — skipping seeding.");
            }
        } catch (Exception e) {
            log.error("❌ Error seeding ImportDocument: {}", e.getMessage(), e);
        }
    }

    public static <T> T getRandomOrCreate(List<T> list, Supplier<T> defaultCreator) {
        if (list == null || list.isEmpty()) {
            return defaultCreator.get();
        }
        int index = RANDOM.nextInt(list.size());
        return list.get(index);
    }
}
