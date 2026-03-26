package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import vasp.backend.entities.Expense;
import vasp.backend.repositories.expense.ExpenseRepository;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockExpenseSeeder {
    private final ExpenseRepository expenseRepository;

    public void seedSimpleData() {
        try {
            if (expenseRepository.count() == 0) {
                Expense expense1 = new Expense();
                expense1.setCode("0S-1");
                expense1.setName("Office Supplies");

                Expense expense2 = new Expense();
                expense2.setCode("TE-1");
                expense2.setName("Travel Expenses");

                Expense expense3 = new Expense();
                expense3.setCode("SS-1");
                expense3.setName("Software Subscriptions");

                Expense expense4 = new Expense();
                expense4.setCode("UTL-1");
                expense4.setName("Utilities");

                expenseRepository.saveAll(List.of(expense1, expense2, expense3, expense4));

                log.info("Mock expense data seeding is not implemented yet.");
            }
        } catch (Exception e) {
            log.error("Error seeding mock expenses: {}", e.getMessage());
        }
    }
}
