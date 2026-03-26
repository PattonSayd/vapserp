package vasp.backend.sandbox;

import com.github.javafaker.Faker;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import vasp.backend.entities.Currency;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.*;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.price.PriceType;
import vasp.backend.enums.AreaType;
import vasp.backend.enums.PriceCalculationType;
import vasp.backend.enums.customer.BusinessType;
import vasp.backend.enums.customer.PartyType;
import vasp.backend.repositories.AreaRepository;
import vasp.backend.repositories.CurrencyRepository;
import vasp.backend.repositories.customer.CustomerMainGroupRepository;
import vasp.backend.repositories.customer.CustomerRepository;
import vasp.backend.repositories.customer.CustomerSubGroupRepository;
import vasp.backend.repositories.employee.EmployeeRepository;
import vasp.backend.repositories.price.PriceTypeRepository;

import java.math.BigDecimal;
import java.util.*;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockCustomerDataSeeder {
    private final CustomerRepository customerRepository;
    private final CustomerMainGroupRepository customerMainGroupRepository;
    private final CustomerSubGroupRepository customerSubGroupRepository;
    private final CurrencyRepository currencyRepository;
    private final EmployeeRepository employeeRepository;
    private final AreaRepository areaRepository;
    private final PriceTypeRepository priceTypeRepository;


    @Transactional
    public Map<String, Object> seedSimpleCustomerData(int numberOfCustomers) {
        Map<String, Object> result = new HashMap<>();
        Logger log = LoggerFactory.getLogger(getClass());

        try {
            if (customerRepository.count() > 0) {
                log.info("Customer data already exists. Skipping seeding.");
                result.put("success", true);
                result.put("message", "Customer data already exists. Skipping seeding.");
                return result;
            }

            // Customer main group
            Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
            CustomerMainGroup mainGroup = createMainGroup(faker.commerce().department());
            // Customer subgroup
            Faker faker1 = new Faker(new Locale.Builder().setLanguage("tr").build());
            CustomerSubGroup subGroup = createSubGroup(faker1.commerce().department(), mainGroup);
            //Currency
            Currency currency = createCurrency();
            //Representative
            Employee representative = createRepresentative();
            //Areas
            List<Area> areas = createAreas();
            //Price type
            PriceType priceType = createPriceType();


            // Generate multiple customer entries
            List<String> names = new ArrayList<>();
            for (int i = 0; i < numberOfCustomers; i++) {
                Customer customer = new Customer();
                customer.setCode("C" + faker.number().digits(6));
                customer.setName(faker.company().name());
                customer.setTin("TAX" + faker.number().digits(4));
                customer.setPartyType(PartyType.BOTH);
                customer.setBusinessType(BusinessType.BUY_SELL);
                customer.setCurrency(currency);

                customer.setRepresentative(representative);
                customer.setMainGroup(mainGroup);
                customer.setSubGroup(subGroup);

                customer.setRegion(areas.stream().filter(a -> a.getAreaType() == AreaType.REGION)
                        .findFirst()
                        .orElse(null));
                customer.setPriceType(priceType);

                boolean chainOfStore = faker.random().nextBoolean();
                customer.setChainOfStores(chainOfStore);


                if (chainOfStore) {
                    List<StoreBranch> branches = new ArrayList<>();
                    for (int b = 0; b < 3; b++) {
                        StoreBranch branch = new StoreBranch();
                        branch.setCode(customer.getCode() + "-B" + b);
                        branch.setName(faker.company().name());
                        branch.setTin(customer.getCode() + faker.number().digits(4));
                        branch.setRepresentative(customer.getRepresentative());
                        branch.setRegion(customer.getRegion());
                        branch.setCustomer(customer);
                        branches.add(branch);
                    }
                    customer.setBranches(branches);
                } else {
                    customer.setBranches(null);
                }


                List<Address> addresses = new ArrayList<>();
                for (int j = 0; j < 3; j++) {
                    Address address = new Address();
                    address.setAddressNo(j + 1);
                    address.setAddress(faker.address().secondaryAddress());
                    address.setStreet(faker.address().streetAddress());
                    address.setBuildingNumber(faker.address().buildingNumber());
                    address.setLatitude(faker.address().latitude());
                    address.setLongitude(faker.address().longitude());
                    address.setPostalCode(faker.address().zipCode());
                    address.setCustomer(customer);
                    if (chainOfStore) {
                        address.setStoreBranch(customer.getBranches().get(j));
                    }
                    addresses.add(address);
                }
                customer.setAddresses(addresses);
                customer.setAdditionalDetails(null);

                customer = customerRepository.save(customer);

                names.add(customer.getName());
            }
            // Populate result map
            result.put("mainGroup Id:", mainGroup.getId());
            result.put("mainGroup Name:", mainGroup.getName());
            result.put("subgroup Id:", subGroup.getId());
            result.put("subgroup Name:", subGroup.getName());
            result.put("customer names", names);
            result.put("success", true);
        } catch (Exception e) {
            log.error("Failed to seed simple customer data: {}", e.getMessage(), e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        return result;
    }


    private CustomerMainGroup createMainGroup(String name) {
        CustomerMainGroup mainGroup = new CustomerMainGroup();
        mainGroup.setName(name);
        return customerMainGroupRepository.save(mainGroup);
    }

    private CustomerSubGroup createSubGroup(String name, CustomerMainGroup mainGroup) {
        CustomerSubGroup subGroup = new CustomerSubGroup();
        subGroup.setName(name);
        subGroup.setMainGroup(mainGroup);
        return customerSubGroupRepository.save(subGroup);
    }

    private Currency createCurrency() {
        if (currencyRepository.existsByCode("AZN")) {
            return currencyRepository.findByCode("AZN").get();
        }
        Currency azn = new Currency();
        azn.setCode("AZN");
        azn.setName("Azerbaijani Manat");
        azn.setSymbol("₼");
        azn.setExchangeRateToBase(BigDecimal.valueOf(1.0));
        return currencyRepository.save(azn);
    }

    private Employee createRepresentative() {
        Faker faker = new Faker(new Locale.Builder().setLanguage("tr").build());
        Employee employee = new Employee();
        employee.setName(faker.name().fullName());
        return employeeRepository.save(employee);
    }

    private List<Area> createAreas() {
        List<Area> areas = new ArrayList<>();

        // COUNTRY
        Area country = areaRepository.findByCode("AZ")
                .orElseGet(() -> {
                    Area a = new Area();
                    a.setCode("AZ");
                    a.setName("Azerbaycan");
                    a.setDescription("Azerbaycan");
                    a.setAreaType(AreaType.COUNTRY);
                    return areaRepository.save(a);
                });
        areas.add(country);

        // CITY (parent: COUNTRY)
        Area city = areaRepository.findByCode("BAKI")
                .orElseGet(() -> {
                    Area a = new Area();
                    a.setParentId(country.getId());
                    a.setCode("BAKI");
                    a.setName("Baki");
                    a.setDescription("Baki");
                    a.setAreaType(AreaType.CITY);
                    return areaRepository.save(a);
                });
        areas.add(city);

        // DISTRICT (parent: CITY)
        Area district = areaRepository.findByCode("NAR")
                .orElseGet(() -> {
                    Area a = new Area();
                    a.setParentId(city.getId());
                    a.setCode("NAR");
                    a.setName("Narimanov");
                    a.setDescription("Narimanov");
                    a.setAreaType(AreaType.DISTRICT);
                    return areaRepository.save(a);
                });
        areas.add(district);

        // REGION (parent: COUNTRY)
        Area region = areaRepository.findByCode("ABSH")
                .orElseGet(() -> {
                    Area a = new Area();
                    a.setParentId(country.getId());
                    a.setCode("ABSH");
                    a.setName("Abseron");
                    a.setDescription("Abseron");
                    a.setAreaType(AreaType.REGION);
                    return areaRepository.save(a);
                });
        areas.add(region);

        return areas;
    }

    private PriceType createPriceType() {
        return priceTypeRepository.findByName("Satış").orElseGet(() -> {
            PriceType priceType = new PriceType();
            priceType.setName("Satış");
            priceType.setCalculationType(PriceCalculationType.MANUAL);
            priceType.setIncludeTax(true);
            return priceTypeRepository.save(priceType);
        });
    }
}
