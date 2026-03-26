package vasp.backend.filter.stock;


import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Component;
import vasp.backend.entities.security.UserPredicates;
import vasp.backend.entities.stock.Stock;
import vasp.backend.enums.FilterCondition;
import vasp.backend.service.security.UserPredicateService;
import vasp.backend.service.security.UserService;

import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;


@Component
public final class StockFilterSpecification {

    private final UserPredicateService predicateService;
    private final UserService userService;



    private StockFilterSpecification(UserPredicateService predicateService, UserService userService) {
        this.predicateService = predicateService;
        this.userService = userService;
    }

    public  Specification<Stock> defaultFilters(String operation) {
        return (root, query, cb) -> {
            List<Predicate> predicateList = new ArrayList<>();

            List<UserPredicates> predicates = predicateService.getAllUserPredicatesByUserId(userService.currentUserId(),operation);
            // Get all declared fields of the Stock class
            Field[] stockFields = Stock.class.getDeclaredFields();

            for (UserPredicates userPredicate : predicates) {
                String fieldName = userPredicate.getField(); // e.g., "code"
                // Check if the field exists in the Stock class
                boolean fieldExists = Arrays.stream(stockFields)
                        .anyMatch(field -> field.getName().equals(fieldName));
                // If the field exists, add it to the query
                if (fieldExists) {
                    // Example: Filter for "code"
                    if ("code".equals(fieldName)) {
                            String value = userPredicate.getValue();

                            if (userPredicate.getFilterCondition() == FilterCondition.EQUALS) {
                                predicateList.add(cb.equal(root.get(fieldName), value));
                            }
                    }
                }
            }

            return predicateList.isEmpty() ? cb.conjunction() : cb.and(predicateList.toArray(new Predicate[0]));
        };
    }
}