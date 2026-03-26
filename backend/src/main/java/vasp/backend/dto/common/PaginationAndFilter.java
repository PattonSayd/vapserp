package vasp.backend.dto.common;


import com.fasterxml.jackson.annotation.JsonProperty;
import io.micrometer.common.lang.Nullable;
import jakarta.validation.constraints.Min;
import lombok.Getter;
import lombok.Setter;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.Set;

@Getter
@Setter
public class PaginationAndFilter {

    @JsonProperty("filters")
    private List<SearchRequestDto> searchRequestDto;

    @Min(0)
    @JsonProperty("page")
    private Integer page = 0;

    @Min(1)
    @JsonProperty("size")
    private Integer size = 30;

    @JsonProperty("sort")
    private String sort;

    private GlobalOperator globalOperator = GlobalOperator.AND;

    public enum GlobalOperator{
        AND, OR
    }

    public Pageable toPageable(@Nullable Set<String> allowedSortProps, Sort defaultSort) {
        int p = (page == null || page < 0) ? 0 : page;
        int s = (size == null) ? 30 : Math.max(1, Math.min(size, 200));

        // If no whitelist provided, ignore client sort and use default
        Sort sortObj = (allowedSortProps == null || allowedSortProps.isEmpty())
                ? (defaultSort == null ? Sort.unsorted() : defaultSort)
                : parseSort(sort, allowedSortProps).orElse(
                defaultSort == null ? Sort.unsorted() : defaultSort
        );

        return PageRequest.of(p, s, sortObj);
    }

    public static Optional<Sort> parseSort(@Nullable String raw, @Nullable Set<String> allowed) {
        if (raw == null || raw.isBlank() || allowed == null || allowed.isEmpty()) {
            return Optional.empty(); // caller will use default
        }
        List<Sort.Order> orders = new ArrayList<>();
        for (String token : raw.split("[;|]")) {
            token = token.trim();
            if (token.isEmpty()) continue;

            String prop;
            Sort.Direction dir = Sort.Direction.ASC;

            if (token.contains(",")) {
                String[] parts = token.split(",", 2);
                prop = parts[0].trim();
                dir = Sort.Direction.fromOptionalString(parts[1].trim()).orElse(Sort.Direction.ASC);
            } else if (token.startsWith("-")) {
                prop = token.substring(1).trim();
                dir = Sort.Direction.DESC;
            } else if (token.startsWith("+")) {
                prop = token.substring(1).trim();
                dir = Sort.Direction.ASC;
            } else {
                prop = token;
            }

            if (!prop.isBlank() && allowed.contains(prop)) {
                orders.add(Sort.Order.by(prop).with(dir).ignoreCase());
            }
        }
        return orders.isEmpty() ? Optional.empty() : Optional.of(Sort.by(orders));
    }
}
