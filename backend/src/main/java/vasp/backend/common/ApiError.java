package vasp.backend.common;


import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import vasp.backend.enums.ErrorCode;

import java.time.Instant;
import java.util.List;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter

/*
 * ApiError class represents a standardized error response structure.
 * It used with ResponseWrapper to encapsulate error responses.
 */
public class ApiError {

    private String type;                // "https://gitlab.vaps.uk/root/vapserp/-/wikis/home/errors#bar_chart-error-code-table"
    private String title;               // "User Not Found"
    private String code;                // "3001"
    private List<String> details;       // "User not found."
    private String instance;            // "/users/123"
    private String timestamp;           // "2023-10-01T12:00:00Z"
    private String module;                // "module_name" (optional, can be used to specify the module where the error occurred)

    /**
     * Constructor for ApiError with ErrorCode and details.
     *
     * @param code     ErrorCode enum representing the error type
     * @param details  error details, typically a list of messages
     * @param instance the instance where the error occurred, usually a URI or endpoint
     * @param module   the module where the error occurred, can be null or empty if not applicable
     */
    public ApiError(ErrorCode code, List<String> details, String instance, String module) {
        this.type = code.getType();
        this.title = code.getMessage();
        this.code = code.getCode();
        this.details = details;
        this.instance = instance;
        this.timestamp = Instant.now().toString();
        this.module = module != null ? module : "unknown";
    }

    /**
     * Constructor for ApiError with a single detail message.
     *
     * @return String <br><b>code</b> : <b>title</b> at <b>instance</b> on <b>timestamp</b> format
     */
    @Override
    public String toString() {
        return code + " : " + title + " at " + instance + " on " + timestamp;
    }
}
