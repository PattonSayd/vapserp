package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.purchasing.*;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.UnitTypeEnum;
import vasp.backend.repositories.employee.EmployeeRepository;
import vasp.backend.repositories.purchasing.*;
import vasp.backend.repositories.stock.unit.UnitRepository;

import java.util.List;
import java.util.Random;
import java.util.function.Supplier;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockFixedAssetSeeder {

    private static final Random RANDOM = new Random();

    private final FixedAssetRepository fixedAssetRepository;
    private final UnitRepository unitRepository;
    private final AssignedDepartmentRepository assignedDepartmentRepository;
    private final EmployeeRepository employeeRepository;
    private final FixedAssetsMainGroupRepository mainGroupRepository;
    private final FixedAssetsSubGroupRepository subGroupRepository;
    private final FixedAssetsAccountingGroupRepository assetsAccountingGroupRepository;

    @Transactional
    public void seedSimpleData() {
        try {
            if (fixedAssetRepository.count() == 0) {

                List<Unit> units = unitRepository.findAll();
                List<AssignedDepartment> assignedDepartments = assignedDepartmentRepository.findAll();
                List<Employee> employees = employeeRepository.findAll();
                List<FixedAssetsMainGroup> mainGroups = mainGroupRepository.findAll();
                List<FixedAssetsSubGroup> subGroups = subGroupRepository.findAll();
                List<FixedAssetsAccountingGroup> accountingGroups = assetsAccountingGroupRepository.findAll();


                FixedAsset fixedAsset = new FixedAsset();
                fixedAsset.setCode("FS1");
                fixedAsset.setName("Fixed Asset 1");
                fixedAsset.setDescription("Fixed asset 1 description");
                //get random unit or create
                fixedAsset.setUnit(getRandomOrCreate(units, () -> {
                    Unit unit = new Unit();
                    unit.setCode("piece");
                    unit.setUnitType(UnitTypeEnum.QUANTITY);
                    return unit;
                }));

                //get random assigned department or create
                fixedAsset.setAssignedDepartment(getRandomOrCreate(assignedDepartments, () -> {
                    AssignedDepartment assignedDepartment = new AssignedDepartment();
                    assignedDepartment.setCode("DEP1");
                    assignedDepartment.setName("Department 1");
                    return assignedDepartment;
                }));

                //get random employee or create
                fixedAsset.setAssignedEmployee(getRandomOrCreate(employees, () -> {
                    Employee employee = new Employee();
                    employee.setName("Department 1");
                    return employee;
                }));

                //get random main or create
                fixedAsset.setMainGroup(getRandomOrCreate(mainGroups, () -> {
                    FixedAssetsMainGroup mainGroup = new FixedAssetsMainGroup();
                    mainGroup.setName("Main Group 1");
                    return mainGroup;
                }));


                //get random sub or create
                fixedAsset.setSubGroup(getRandomOrCreate(subGroups, () -> {
                    FixedAssetsSubGroup subGroup = new FixedAssetsSubGroup();
                    subGroup.setName("Sub Group 1");
                    subGroup.setMainGroup(fixedAsset.getMainGroup());
                    return subGroup;
                }));

                fixedAsset.setDepreciationRate(1.0);

                //get random accounting group or create
                fixedAsset.setAccountingGroup(getRandomOrCreate(accountingGroups, () -> {
                    AccountingAccount fixedAccountingAccount = new AccountingAccount();
                    fixedAccountingAccount.setName("Fixed Accounting Acoount 1");
                    AccountingAccount expenseAccountingAccount = new AccountingAccount();
                    expenseAccountingAccount.setName("Expense Acoount 1");
                    AccountingAccount salesAccountingAccount = new AccountingAccount();
                    salesAccountingAccount.setName("Sales Acoount 1");

                    FixedAssetsAccountingGroup assetsAccountingGroup = new FixedAssetsAccountingGroup();
                    assetsAccountingGroup.setName("Accounting Group 1");
                    assetsAccountingGroup.setFixedAssetAccount(fixedAccountingAccount);
                    assetsAccountingGroup.setDepreciationExpenseAccount(expenseAccountingAccount);
                    assetsAccountingGroup.setSalesProfitAccount(salesAccountingAccount);

                    return assetsAccountingGroup;
                }));

                fixedAssetRepository.save(fixedAsset);
                log.info("✅ Default FixedAssetsAccountingGroups seeded successfully.");
            } else {
                log.info("ℹ️ FixedAssetsAccountingGroups already exist — skipping seeding.");
            }
        } catch (Exception e) {
            log.error("❌ Error seeding FixedAssetsAccountingGroups: {}", e.getMessage(), e);
        }
    }

    public static <T> T getRandomOrCreate(List<T> list, Supplier<T> defaultCreator) {
        if (list == null || list.isEmpty()) {
            // Boşsa zorunlu alanlarla yeni nesne oluştur
            return defaultCreator.get();
        }
        int index = RANDOM.nextInt(list.size());
        return list.get(index);
    }
}
