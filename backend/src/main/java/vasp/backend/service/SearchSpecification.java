package vasp.backend.service;

import jakarta.persistence.criteria.*;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;

@Service
public class SearchSpecification<T> {

    public Specification<T> getSearchSpecification(List<SearchRequestDto> searchRequestDtoList, PaginationAndFilter.GlobalOperator globalOperator) {
        return (root, query, criteriaBuilder) -> {

            if (CollectionUtils.isEmpty(searchRequestDtoList)) {
                return criteriaBuilder.conjunction();
            }

            List<Predicate> predicates = new ArrayList<>();

            for (SearchRequestDto searchRequestDto : searchRequestDtoList) {
                // Get the path for the column (handles both simple and joined columns)
                Path<?> columnPath = getColumnPath(root, searchRequestDto.getColumn());

                switch (searchRequestDto.getOperator()) {
                    case EQUAL:

                        if (columnPath.getJavaType() == UUID.class) {
                            UUID uuidValue = UUID.fromString(searchRequestDto.getValue());
                            Predicate equal = criteriaBuilder.equal(columnPath, uuidValue);
                            predicates.add(equal);
                        } else if (columnPath.getJavaType().isEnum()) {
                            int ordinal = Integer.parseInt(searchRequestDto.getValue());
                            predicates.add(criteriaBuilder.equal(columnPath, ordinal));
                        } else if (columnPath.getJavaType() == String.class) {
                            // Case-insensitive for String fields (lower-case comparison)
                            Expression<String> stringExpression = columnPath.as(String.class);
                            Predicate equal = criteriaBuilder.equal(
                                    criteriaBuilder.lower(stringExpression),
                                    searchRequestDto.getValue().toLowerCase()
                            );
                            predicates.add(equal);
                        } else {
                            // Handle other types (Integer, etc.)
                            Predicate equal = criteriaBuilder.equal(columnPath, searchRequestDto.getValue());
                            predicates.add(equal);
                        }
                        break;

                    case NOT_EQUAL:

                        if (columnPath.getJavaType() == UUID.class) {
                            UUID uuidValue = UUID.fromString(searchRequestDto.getValue());
                            Predicate equal = criteriaBuilder.notEqual(columnPath, uuidValue);
                            predicates.add(equal);
                        } else if (columnPath.getJavaType().isEnum()) {
                            int ordinal = Integer.parseInt(searchRequestDto.getValue());
                            predicates.add(criteriaBuilder.notEqual(columnPath, ordinal));
                        } else if (columnPath.getJavaType() == String.class) {
                            // Case-insensitive for String fields (lower-case comparison)
                            Expression<String> stringExpression = columnPath.as(String.class);
                            Predicate equal = criteriaBuilder.notEqual(
                                    criteriaBuilder.lower(stringExpression),
                                    searchRequestDto.getValue().toLowerCase()
                            );
                            predicates.add(equal);
                        } else {
                            // Handle other types (String, Integer, etc.)
                            Predicate equal = criteriaBuilder.notEqual(columnPath, searchRequestDto.getValue());
                            predicates.add(equal);
                        }
                        break;

                    case LIKE:
                        Predicate like = criteriaBuilder.like(criteriaBuilder.lower(columnPath.as(String.class)), "%" + searchRequestDto.getValue().toLowerCase() + "%");
                        predicates.add(like);
                        break;

                    case NOT_LIKE:
                        Predicate notLike = criteriaBuilder.notLike(criteriaBuilder.lower(columnPath.as(String.class)), "%" + searchRequestDto.getValue() + "%");
                        predicates.add(notLike);
                        break;

                    case IN:

                        if (columnPath.getJavaType() == UUID.class) {
                            String[] split = searchRequestDto.getValue().split(",");
                            List<UUID> uuids = Arrays.stream(split)
                                    .map(x -> UUID.fromString(x.trim()))
                                    .toList();
                            Predicate in = columnPath.in(uuids);
                            predicates.add(in);
                        } else if (columnPath.getJavaType().isEnum()) {
                            String[] split = searchRequestDto.getValue().split(",");
                            List<Integer> ordinalList = Arrays.stream(split)
                                    .map(String::trim)
                                    .map(Integer::parseInt)
                                    .toList();
                            predicates.add(columnPath.in(ordinalList));
                        } else {
                            String[] split = searchRequestDto.getValue().split(",");
                            Predicate in = columnPath.in(Arrays.asList(split));
                            predicates.add(in);
                        }

                        break;

                    case NOT_IN:

                        if (columnPath.getJavaType() == UUID.class) {
                            String[] split = searchRequestDto.getValue().split(",");
                            List<UUID> uuids = Arrays.stream(split)
                                    .map(x -> UUID.fromString(x.trim()))
                                    .toList();
                            Predicate in = columnPath.in(uuids).not();
                            predicates.add(in);
                        } else if (columnPath.getJavaType().isEnum()) {
                            String[] split = searchRequestDto.getValue().split(",");
                            List<Integer> ordinalList = Arrays.stream(split)
                                    .map(String::trim)
                                    .map(Integer::parseInt)
                                    .toList();
                            predicates.add(columnPath.in(ordinalList).not());
                        } else {
                            String[] split = searchRequestDto.getValue().split(",");
                            Predicate notIn = columnPath.in(Arrays.asList(split)).not();
                            predicates.add(notIn);
                        }

                        break;
                    case GREATER_THAN:
                        Predicate greater = criteriaBuilder.greaterThan(columnPath.as(String.class), searchRequestDto.getValue());
                        predicates.add(greater);
                        break;

                    case LESS_THAN:
                        Predicate lessThan = criteriaBuilder.lessThan(columnPath.as(String.class), searchRequestDto.getValue());
                        predicates.add(lessThan);
                        break;

                    case BETWEEN:
                        String[] splitBetween = searchRequestDto.getValue().split(",");
                        Predicate between = criteriaBuilder.between(
                                columnPath.as(Long.class),
                                Long.parseLong(splitBetween[0]),
                                Long.parseLong(splitBetween[1])
                        );
                        predicates.add(between);
                        break;

                    default:
                        throw new IllegalStateException("Unexpected value: " + searchRequestDto.getOperator());
                }
            }

            if (globalOperator.equals(PaginationAndFilter.GlobalOperator.AND)) {
                return criteriaBuilder.and(predicates.toArray(new Predicate[0]));
            } else {
                return criteriaBuilder.or(predicates.toArray(new Predicate[0]));
            }
        };
    }

    private Path<?> getColumnPath(Root<?> root, String column) {
        // Check if column contains dot (indicating a join)
        if (column.contains(".")) {
            String[] parts = column.split("\\.");

            if (parts.length != 2) {
                throw new IllegalStateException("Invalid column format. Expected format: 'joinTable.column', got: " + column);
            }

            String joinTable = parts[0];
            String joinColumn = parts[1];
            // Create join and return the path to the joined column
            Join<?, ?> join = root.join(joinTable);
            return join.get(joinColumn);

        } else {
            // Simple column, return direct path
            return root.get(column);
        }
    }


}
