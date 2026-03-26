package vasp.backend.common;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.Setter;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import vasp.backend.enums.ErrorCode;
import vasp.backend.enums.IModule;

import java.util.List;

@Getter
@Setter
@AllArgsConstructor
public class ResponseWrapper<T> {
    private boolean success;
    private T data;
    private ApiError error;
    private String message;

    /**
     * Creates a successful response with only data.
     *
     * @return ResponseWrapper with success status
     */
    public static <T> ResponseWrapper<T> success(T data) {
        return new ResponseWrapper<>(true, data, null, null);
    }

    public static <T> ResponseWrapper<T> success() {
        return new ResponseWrapper<>(true, null, null, null);
    }

    /**
     * Creates a successful response with data and a custom message.
     *
     * @param data    the data to include in the response
     * @param message the message to include in the response
     *
     * @return ResponseWrapper with success status and data
     */
    public static <T> ResponseWrapper<T> success(T data, String message) {
        return new ResponseWrapper<>(true, data, null, message);
    }

    /**
     * Creates an error response with a custom message.
     *
     * @param message the error message to include
     *
     * @return ResponseWrapper with error details
     */
    public static <T> ResponseWrapper<T> error(String message) {
        String instance = "/unknown";
        ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attrs != null) {
            instance = attrs.getRequest().getRequestURI();
        }

        ApiError apiError = new ApiError(
                ErrorCode.ERROR,
                List.of(message),
                instance,
                null
        );
        return new ResponseWrapper<>(false, null, apiError, apiError.toString());
    }

    /**
     * Creates an error response with a default error code and message.
     *
     * @param errorCode the error code to use
     *
     * @return ResponseWrapper with error details
     */
    public static <T> ResponseWrapper<T> error(ErrorCode errorCode) {
        String instance = "/unknown";
        ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attrs != null) {
            instance = attrs.getRequest().getRequestURI();
        }

        ApiError apiError = new ApiError(
                errorCode,
                List.of(errorCode.getMessage()),
                instance,
                null
        );
        return new ResponseWrapper<>(false, null, apiError, apiError.toString());
    }

    /**
     * Creates an error response with a specific error code and module.
     *
     * @param errorCode the error code to use
     * @param module    the module where the error occurred
     *
     * @return ResponseWrapper with error details
     */
    public static <T> ResponseWrapper<T> error(ErrorCode errorCode, IModule module) {
        String instance = "/unknown";
        ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attrs != null) {
            instance = attrs.getRequest().getRequestURI();
        }

        ApiError apiError = new ApiError(
                errorCode,
                List.of(errorCode.getMessage()),
                instance,
                module.toString()
        );
        return new ResponseWrapper<>(false, null, apiError, apiError.toString());
    }

    /**
     * Creates an error response with a specific error code, module, and additional details.
     *
     * @param errorCode the error code to use
     * @param module    the module where the error occurred
     * @param details   additional details about the error
     *
     * @return ResponseWrapper with error details
     */
    public static <T> ResponseWrapper<T> error(ErrorCode errorCode, IModule module, String... details) {
        String instance = "/unknown";
        ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attrs != null) {
            instance = attrs.getRequest().getRequestURI();
        }

        ApiError apiError = new ApiError(
                errorCode,
                List.of(details),
                instance,
                module.toString()
        );
        return new ResponseWrapper<>(false, null, apiError, apiError.toString());
    }

    /**
     * Creates an error response with a specific error code and additional details.
     *
     * @param errorCode the error code to use
     * @param details   additional details about the error
     *
     * @return ResponseWrapper with error details
     */
    public static <T> ResponseWrapper<T> error(ErrorCode errorCode, String... details) {
        String instance = "/unknown";
        ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        if (attrs != null) {
            instance = attrs.getRequest().getRequestURI();
        }

        ApiError apiError = new ApiError(
                errorCode,
                List.of(details),
                instance,
                null
        );
        return new ResponseWrapper<>(false, null, apiError, apiError.toString());
    }
}