package vasp.backend.service.movement.common;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovementLine;

import java.math.BigDecimal;
import java.util.Collection;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.function.Function;


public final class BaseMovementService {

    private BaseMovementService() {
    }

    /*
     * Calculates the total of a specific BigDecimal field from a collection of items.
     *
     * @param items     The collection of items to process.
     * @param extractor A function to extract the BigDecimal value from each item.
     * @param <T>       The type of items in the collection.
     * @return The total as a BigDecimal.
     */
    public static <T> BigDecimal calculateTotal(
            Collection<T> items,
            Function<T, BigDecimal> extractor
    ) {
        if (items == null || items.isEmpty()) {
            return BigDecimal.ZERO;
        }

        return items.stream()
                .map(extractor)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    /*
     * Maps colors from a StockMovementLine to a list of NamedRef DTOs.
     *
     * @param movementLine The StockMovementLine entity containing color information.
     * @return A list of NamedRef DTOs representing the colors.
     */
    public static List<NamedRef> mapColorsToNamedRefs(StockMovementLine movementLine) {
        return Optional.ofNullable(movementLine)
                .map(StockMovementLine::getColors)
                .orElse(List.of())
                .stream()
                .filter(Objects::nonNull)
                .map(colorLine -> new NamedRef(
                        colorLine.getColor().getId(),
                        colorLine.getColor().getName()
                ))
                .toList();
    }


    /*
     * Maps sizes from a StockMovementLine to a list of NamedRef DTOs.
     *
     * @param movementLine The StockMovementLine entity containing size information.
     * @return A list of NamedRef DTOs representing the sizes.
     */
    public static List<NamedRef> mapSizesToNamedRefs(StockMovementLine movementLine) {
        return Optional.ofNullable(movementLine)
                .map(StockMovementLine::getSizes)
                .orElse(List.of()) // handle null
                .stream()
                .filter(Objects::nonNull)
                .map(sizeLine -> new NamedRef(
                        sizeLine.getSize().getId(),
                        sizeLine.getSize().getName()
                ))
                .toList();
    }


    /*
     * Maps serial numbers from a StockMovementLine to a list of NamedRef DTOs.
     *
     * @param movementLine The StockMovementLine entity containing serial number information.
     * @return A list of NamedRef DTOs representing the serial numbers.
     */
    public static List<NamedRef> mapSerialNumbersToNamedRefs(StockMovementLine movementLine) {
        return Optional.ofNullable(movementLine)
                .map(StockMovementLine::getSerialNumbers)
                .orElse(List.of())
                .stream()
                .filter(Objects::nonNull)
                .map(snLine -> new NamedRef(
                        snLine.getSerialNumber().getId(),
                        snLine.getSerialNumber().getSerial()
                ))
                .toList();
    }

}
