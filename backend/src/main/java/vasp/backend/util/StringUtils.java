package vasp.backend.util;

import java.util.Locale;

/**
 * String utility helpers for normalizing values used as keys/identifiers.
 *
 * <p><b>Normalization policy</b>:
 * - Trim leading/trailing whitespace
 * - Convert to lower-case using {@link java.util.Locale#ROOT}
 *
 * <p>Typical use cases:
 * - Persisting case-insensitive identifiers (e.g., document and field names)
 * - Building unique keys or performing equality checks safely
 *
 * <p><b>Null handling</b>:
 * - {@link #normalize(String)} returns {@code null} if input is {@code null}
 * - {@link #normalizeRequired(String, String)} throws {@link IllegalArgumentException} when input is {@code null}
 */
public final class StringUtils {

    private StringUtils() {}

    /**
     * Normalize a string by trimming and converting to lower-case (ROOT locale).
     *
     * <p>Examples:
     * <pre>
     * normalize("  AreaDto ")   => "areadto"
     * normalize(null)            => null
     * </pre>
     *
     * @param input source string, may be {@code null}
     * @return normalized string, or {@code null} when input is {@code null}
     */
    public static String normalize(String input) {
        if (input == null) return null;
        return input.trim().toLowerCase(Locale.ROOT);
    }

    /**
     * Normalize a required string.
     *
     * <p>Throws {@link IllegalArgumentException} when the input is {@code null}.
     *
     * <p>Examples:
     * <pre>
     * normalizeRequired("docName", "  STOCKDTO  ") => "stockdto"
     * normalizeRequired("fieldName", null)         => throws IllegalArgumentException("fieldName must not be null")
     * </pre>
     *
     * @param name logical parameter name used in exception messages
     * @param input source string, must not be {@code null}
     * @return normalized string (never {@code null})
     * @throws IllegalArgumentException when {@code input} is {@code null}
     */
    public static String normalizeRequired(String name, String input) {
        if (input == null) {
            throw new IllegalArgumentException(name + " must not be null");
        }
        return normalize(input);
    }
}
