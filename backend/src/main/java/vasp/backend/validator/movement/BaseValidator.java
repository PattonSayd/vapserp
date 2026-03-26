package vasp.backend.validator.movement;

import lombok.RequiredArgsConstructor;
import vasp.backend.dto.movement.common.BaseMovementFields;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.dto.stock.StockDto;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.service.stock.StockService;
import vasp.backend.validator.Validator;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.IntStream;

@RequiredArgsConstructor
public abstract class BaseValidator<T, D> implements Validator<T> {

    protected final StockService stockService;

    /**
     * Validate that line numbers in the details are sequential starting from 1.
     *
     * @param details              the list of detail items to validate
     * @param lineNumberExtractor  function to extract line number from a detail item
     * @throws ValidationException if line numbers are not sequential starting from 1
     */
    protected void validateLineNumbers(List<? extends D> details,
                                       Function<D, Integer> lineNumberExtractor) {
        if (details == null || details.isEmpty()) {
            throw new ValidationException("Details cannot be empty");
        }

        var lineNumbers = details.stream()
                .map(lineNumberExtractor)
                .sorted()
                .toList();

        boolean sequential = IntStream.range(0, lineNumbers.size())
                .allMatch(i -> lineNumbers.get(i) == i + 1);

        if (!sequential)
            throw new ValidationException("Line numbers must start from 1 and be sequential (1,2,3,...)");
    }

    protected <V extends BaseMovementFields> void validateDetails(V incoming) {
        if (incoming.details() == null || incoming.details().isEmpty()) {
            throw new ValidationException("Details cannot be empty");
        }
    }

    /**
     * Validate that the net totals in the details match the expected values
     * calculated from quantity and price.
     *
     * @param details        the list of detail items to validate
     * @param qtyExtractor   function to extract quantity from a detail item
     * @param priceExtractor function to extract price from a detail item
     * @throws ValidationException if any net total does not match the expected value
     */
    protected void validateSubTotals(
            List<? extends D> details,
            Function<D, BigDecimal> qtyExtractor,
            Function<D, BigDecimal> priceExtractor,
            Function<D, BigDecimal> subTotalExtractor) {

        for (D d : details) {
            BigDecimal qty = qtyExtractor.apply(d);
            BigDecimal price = priceExtractor.apply(d);
            BigDecimal expected = qty.multiply(price);

            BigDecimal actual = subTotalExtractor.apply(d);

            // Compare with a tolerance if needed (e.g., 0.0001)
            BigDecimal epsilon = new BigDecimal("0.0001");
            if (actual.subtract(expected).abs().compareTo(epsilon) > 0) {
                throw new ValidationException(String.format(
                        "Invalid subtotal: expected %s but got %s", expected, actual
                ));
            }
        }
    }


    /**
     * Validate net totals for a list of details.
     *
     * @param details        the list of detail items
     * @param qtyExtractor   function to extract quantity from a detail item
     * @param priceExtractor function to extract price from a detail item
     * @param netExtractor   function to extract net amount from a detail item
     * @throws ValidationException if any net amount does not match the expected value
     */
    protected void validateNetTotals(
            List<? extends D> details,
            Function<D, BigDecimal> qtyExtractor,
            Function<D, BigDecimal> priceExtractor,
            Function<D, BigDecimal> netExtractor) {

        for (D d : details) {
            // Safely handle possible nulls
            BigDecimal qty = Optional.ofNullable(qtyExtractor.apply(d)).orElse(BigDecimal.ZERO);
            BigDecimal price = Optional.ofNullable(priceExtractor.apply(d)).orElse(BigDecimal.ZERO);
            BigDecimal actual = Optional.ofNullable(netExtractor.apply(d)).orElse(BigDecimal.ZERO);

            // Calculate expected = qty * price
            BigDecimal expected = qty.multiply(price);

            // Define a tolerance (epsilon) for comparison, e.g., 0.0001
            BigDecimal epsilon = new BigDecimal("0.0001");

            // Compare absolute difference
            if (actual.subtract(expected).abs().compareTo(epsilon) > 0) {
                throw new ValidationException(String.format(
                        "Invalid net amount: expected %s but got %s", expected, actual
                ));
            }
        }
    }

    /**
     * Validate tax totals for a list of details.
     *
     * @param details                the list of detail items
     * @param qtyExtractor           function to extract quantity from a detail item
     * @param priceExtractor         function to extract price from a detail item
     * @param discountExtractor      function to extract discount from a detail item
     * @param promoExtractor         function to extract promotion from a detail item
     * @param giftExtractor          function to extract gift from a detail item
     * @param vatTypeExtractor       function to extract VAT type ID from a detail item
     * @param vatAmountExtractor     function to extract VAT amount from a detail item
     * @param exciseTypeExtractor    function to extract excise type ID from a detail item
     * @param exciseAmountExtractor  function to extract excise amount from a detail item
     * @param stockIdExtractor       function to extract stock ID from a detail item
     * @param roadTaxAmountExtractor function to extract road tax amount from a detail item
     * @param subTotalExtractor      function to extract subtotal from a detail item
     * @param netAmountExtractor     function to extract net amount from a detail item
     * @param omvTypeExtractor       function to extract OMV type ID from a detail item
     * @param omvAmountExtractor     function to extract OMV amount from a detail item
     * @param vatRateProvider        function to provide VAT rate given a VAT type ID
     * @param exciseRateProvider     function to provide excise rate given an excise type ID
     * @param omvRateProvider        function to provide OMV rate given an OMV type ID
     * @param roadTaxProvider        function to provide road tax amount given a stock ID
     */
    public void validateTaxTotals(
            List<? extends D> details,
            // required dynamic extractors
            Function<D, BigDecimal> qtyExtractor,
            Function<D, BigDecimal> priceExtractor,
            Function<D, BigDecimal> discountExtractor,
            Function<D, BigDecimal> promoExtractor,
            Function<D, BigDecimal> giftExtractor,

            Function<D, UUID> vatTypeExtractor,
            Function<D, BigDecimal> vatAmountExtractor,

            Function<D, UUID> exciseTypeExtractor,
            Function<D, BigDecimal> exciseAmountExtractor,

            Function<D, UUID> stockIdExtractor,
            Function<D, BigDecimal> roadTaxAmountExtractor,

            Function<D, BigDecimal> subTotalExtractor,
            Function<D, BigDecimal> netAmountExtractor,

            Function<D, UUID> omvTypeExtractor,
            Function<D, BigDecimal> omvAmountExtractor,

            // tax rate providers
            Function<UUID, BigDecimal> vatRateProvider,
            Function<UUID, BigDecimal> exciseRateProvider,
            Function<UUID, BigDecimal> omvRateProvider,
            Function<UUID, BigDecimal> roadTaxProvider
    ) {

        BigDecimal epsilon = new BigDecimal("0.0001");

        for (D d : details) {

            // Extract values safely
            BigDecimal qty = nvl(qtyExtractor.apply(d));
            BigDecimal price = nvl(priceExtractor.apply(d));
            BigDecimal discount = nvl(discountExtractor.apply(d));
            BigDecimal promo = nvl(promoExtractor.apply(d));
            BigDecimal gift = nvl(giftExtractor.apply(d));

            BigDecimal totalDiscount = discount.add(promo).add(gift);

            BigDecimal subTotal = nvl(subTotalExtractor.apply(d));
            BigDecimal netAmount = nvl(netAmountExtractor.apply(d));

            // Tax identifiers
            UUID vatTypeId = vatTypeExtractor.apply(d);
            BigDecimal vatAmount = nvl(vatAmountExtractor.apply(d));

            UUID exciseTypeId = exciseTypeExtractor.apply(d);
            BigDecimal exciseAmount = nvl(exciseAmountExtractor.apply(d));

            UUID stockId = stockIdExtractor.apply(d);
            BigDecimal roadTaxAmount = nvl(roadTaxAmountExtractor.apply(d));

            UUID omvTypeId = omvTypeExtractor.apply(d);
            BigDecimal omvAmount = nvl(omvAmountExtractor.apply(d));

            // === BASE ===
            BigDecimal base = qty.multiply(price).max(BigDecimal.ZERO);

            BigDecimal baseAfterDiscount = base.subtract(totalDiscount).max(BigDecimal.ZERO);

            // === EXCISE ===
            BigDecimal expectedExcise = BigDecimal.ZERO;
            if (exciseTypeId != null)
                expectedExcise = baseAfterDiscount.multiply(exciseRateProvider.apply(exciseTypeId));

            // === VAT ===
            BigDecimal expectedVat = BigDecimal.ZERO;
            if (vatTypeId != null)
                expectedVat = (baseAfterDiscount.add(expectedExcise))
                        .multiply(vatRateProvider.apply(vatTypeId));

            // === ROAD TAX ===
            BigDecimal expectedRoad = BigDecimal.ZERO;
            if (stockId != null)
                expectedRoad = qty.multiply(roadTaxProvider.apply(stockId));

            // === OMV ===
            BigDecimal expectedOmv = BigDecimal.ZERO;
            if (omvTypeId != null)
                expectedOmv = base.multiply(omvRateProvider.apply(omvTypeId));

            // === VALIDATIONS ===

            // Subtotal
            if (!eq(subTotal, base, epsilon))
                throw new ValidationException(
                        "Subtotal mismatch: expected %s but got %s".formatted(base, subTotal)
                );

            // Net total
            BigDecimal expectedNet = baseAfterDiscount
                    .add(expectedExcise)
                    .add(expectedVat)
                    .add(expectedRoad);

            if (!eq(netAmount, expectedNet, epsilon))
                throw new ValidationException(
                        "Net amount mismatch: expected %s but got %s".formatted(expectedNet, netAmount)
                );

            // VAT
            if (vatTypeId != null && !eq(vatAmount, expectedVat, epsilon))
                throw new ValidationException("VAT mismatch");

            // Excise
            if (exciseTypeId != null && !eq(exciseAmount, expectedExcise, epsilon))
                throw new ValidationException("Excise mismatch");

            // Road tax
            if (!eq(roadTaxAmount, expectedRoad, epsilon)) // always true, but logic kept
                throw new ValidationException("Road tax mismatch");

            // OMV
            if (omvTypeId != null && !eq(omvAmount, expectedOmv, epsilon))
                throw new ValidationException("OMV mismatch");
        }
    }

    /**
     * Utility: Null-safe BigDecimal
     */
    private BigDecimal nvl(BigDecimal val) {
        return val == null ? BigDecimal.ZERO : val;
    }

    /**
     * Utility: numeric comparison with epsilon
     */
    private boolean eq(BigDecimal a, BigDecimal b, BigDecimal epsilon) {
        return a.subtract(b).abs().compareTo(epsilon) <= 0;
    }

    /* ============================================================================= */


    /**
     * Validate stock tracking based on the stock's configuration.
     *
     * @param stockId           the UUID of the stock item
     * @param quantity          the quantity being processed
     * @param batchId           the UUID of the batch (if applicable)
     * @param serialNumberCount the count of serial numbers provided (if applicable)
     * @param colors            the list of PartialColorCreateDto representing colors (if applicable)
     * @param sizes             the list of PartialSizeCreateDto representing sizes (if applicable)
     * @throws ValidationException if any validation fails based on the stock's tracking configuration
     */
    protected void validateStockTrackingWithBatch(UUID stockId,
                                                  BigDecimal quantity,
                                                  UUID batchId,
                                                  Integer serialNumberCount,
                                                  List<PartialColorCreateDto> colors,
                                                  List<PartialSizeCreateDto> sizes) {

        Optional<StockDto> stockOpt = stockService.findDtoById(stockId);
        if (stockOpt.isEmpty()) {
            throw new ValidationException(String.format("Stock '%s' not found", stockId));
        }

        StockDto stock = stockOpt.get();

        // TODO: CHECK ODD ONLY STOCKS

        if (serialNumberCount != null && stock.serialNumberTracking()) {
            validateSerials(stockId, quantity, serialNumberCount);
        }
        // Validate colors if tracking by color
         if (stock.trackingByColor()) {
            validateColors(stockId, quantity, colors);
        }
        // Validate sizes if tracking by size
         if (stock.trackingBySize()) {
            validateSizes(stockId, quantity, sizes);
        }
        // Validate batch tracking
         if (stock.trackingPartialNumber() && batchId == null) {
            throw new ValidationException(String.format(
                    "Stock '%s' is tracking by Partial Number but partial number is not provided", stockId));
        }
        else if (Boolean.FALSE.equals(stock.trackingPartialNumber()) && batchId != null) {
            throw new ValidationException(String.format(
                    "Stock '%s' is not tracking by Partial Number but partial number is provided", stockId));
        }
    }
    protected void validateStockTrackingWithSizeSerialAndColors(UUID stockId,
                                                  BigDecimal quantity,
                                                  Integer serialNumberCount,
                                                  List<PartialColorCreateDto> colors,
                                                  List<PartialSizeCreateDto> sizes) {

        Optional<StockDto> stockOpt = stockService.findDtoById(stockId);
        if (stockOpt.isEmpty()) {
            throw new ValidationException(String.format("Stock '%s' not found", stockId));
        }

        StockDto stock = stockOpt.get();

        // TODO: CHECK ODD ONLY STOCKS

        if (serialNumberCount != null && stock.serialNumberTracking()) {
            validateSerials(stockId, quantity, serialNumberCount);
        }
        // Validate colors if tracking by color
        if (stock.trackingByColor()) {
            validateColors(stockId, quantity, colors);
        }
        // Validate sizes if tracking by size
        if (Boolean.TRUE.equals(stock.trackingBySize())) {
            validateSizes(stockId, quantity, sizes);
        }
    }




    /**
     * Validate that the count of serial numbers matches the expected quantity.
     *
     * @param stockId           the UUID of the stock item
     * @param quantity          the expected quantity
     * @param serialNumberCount the count of provided serial numbers
     *
     * @throws ValidationException if the serial number count does not match the expected quantity
     */
    private void validateSerials(UUID stockId, BigDecimal quantity, Integer serialNumberCount) {
        if (serialNumberCount != quantity.intValue()) {
            throw new ValidationException(String.format(
                    "Stock '%s' serial number mismatch: expected %.0f but got %d",
                    stockId, quantity, serialNumberCount
            ));
        }
    }

    /**
     * Validate that the total count of colors matches the expected quantity.
     *
     * @param stockId  the UUID of the stock item
     * @param quantity the expected total quantity
     * @param colors   the list of PartialColorCreateDto representing colors and their counts
     *
     * @throws ValidationException if the total color count does not match the expected quantity
     */
    private void validateColors(UUID stockId, BigDecimal quantity, List<PartialColorCreateDto> colors) {
        BigDecimal total = (colors == null)
                ? BigDecimal.ZERO
                : colors.stream()
                .map(PartialColorCreateDto::count)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        // Compare using compareTo() instead of == or !=
        if (total.compareTo(quantity) != 0) {
            throw new ValidationException(String.format(
                    "Stock '%s' color count mismatch: expected %s but got %s",
                    stockId,
                    quantity.stripTrailingZeros().toPlainString(),
                    total.stripTrailingZeros().toPlainString()
            ));
        }
    }


    /**
     * Validate that the total count of sizes matches the expected quantity.
     *
     * @param stockId  the UUID of the stock item
     * @param quantity the expected total quantity
     * @param sizes    the list of PartialSizeCreateDto representing sizes and their counts
     * @throws ValidationException if the total size count does not match the expected quantity
     */
    private void validateSizes(UUID stockId, BigDecimal quantity, List<PartialSizeCreateDto> sizes) {
        BigDecimal total = (sizes == null || sizes.isEmpty())
                ? BigDecimal.ZERO
                : sizes.stream()
                .map(PartialSizeCreateDto::count)           // already BigDecimal
                .reduce(BigDecimal.ZERO, BigDecimal::add);   // sum safely

        if (total.compareTo(quantity) != 0) {
            throw new ValidationException(String.format(
                    "Stock '%s' size count mismatch: expected %s but got %s",
                    stockId,
                    strip(quantity),
                    strip(total)
            ));
        }
    }

    private String strip(BigDecimal value) {
        return value.stripTrailingZeros().toPlainString();
    }


}
