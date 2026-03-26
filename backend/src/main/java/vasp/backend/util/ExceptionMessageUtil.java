package vasp.backend.util;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class ExceptionMessageUtil {

    private ExceptionMessageUtil() {
        // Prevent instantiation
    }

    /**
     * Extracts a clean user-readable message from a PostgreSQL foreign key constraint violation.
     *
     * Example input:
     * "ERROR: insert or update on table \"stock_movements\" violates foreign key constraint ...
     *  Detail: Key (smv_product_id)=(199beeea-8830-4000-87e7-e7bbe5f6c780) is not present in table \"stocks\"."
     *
     * Example output:
     * "Foreign key violation: Key (smv_product_id)=(199beeea-8830-4000-87e7-e7bbe5f6c780) is not present in table \"stocks\"."
     */
    public static String extractForeignKeyDetail(String rawMessage) {
        try {
            if (rawMessage == null) {
                return "Foreign key violation (no message)";
            }

            // Extract "Detail: ..." portion
            int detailIndex = rawMessage.indexOf("Detail:");
            if (detailIndex != -1) {
                String detail = rawMessage.substring(detailIndex + 7).trim();
                return "Foreign key violation: " + detail.replaceAll("\\s+", " ").trim();
            }

            // Fallback: extract constraint name if available
            int constraintIndex = rawMessage.indexOf("constraint");
            if (constraintIndex != -1) {
                return "Foreign key violation on " + rawMessage.substring(constraintIndex).trim();
            }

            return rawMessage;
        } catch (Exception e) {
            return "Foreign key violation (unable to parse details)";
        }
    }

    /**
     * Attempts to extract the missing entity ID from a PostgreSQL FK violation detail message.
     *
     * Example input:
     * "Key (smv_product_id)=(199beeea-8830-4000-87e7-e7bbe5f6c780) is not present in table \"stocks\"."
     * Example output: "199beeea-8830-4000-87e7-e7bbe5f6c780"
     */
    public static String extractMissingId(String detailMessage) {
        if (detailMessage == null) return null;

        Matcher matcher = Pattern.compile("\\(([^)]+)\\)=\\(([^)]+)\\)").matcher(detailMessage);
        if (matcher.find()) {
            return matcher.group(2); // the UUID or missing value
        }
        return null;
    }

    /**
     * Attempts to extract the referenced table name from a PostgreSQL FK violation detail message.
     *
     * Example input:
     * "Key (smv_product_id)=(...) is not present in table \"stocks\"."
     * Example output: "stocks"
     */
    public static String extractMissingTable(String detailMessage) {
        if (detailMessage == null) return null;

        Matcher matcher = Pattern.compile("table\\s+\"([^\"]+)\"").matcher(detailMessage);
        if (matcher.find()) {
            return matcher.group(1);
        }
        return null;
    }
}
