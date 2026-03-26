package vasp.backend.config;

import com.fasterxml.jackson.databind.JsonMappingException;
import com.fasterxml.jackson.databind.exc.InvalidFormatException;
import jakarta.persistence.EntityNotFoundException;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.ConstraintViolationException;
import jakarta.servlet.http.HttpServletRequest;
import io.micrometer.core.instrument.MeterRegistry;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.servlet.NoHandlerFoundException;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.enums.ErrorCode;
import vasp.backend.exceptions.BusinessException;
import vasp.backend.exceptions.ValidationException;
import vasp.backend.util.ExceptionMessageUtil;

import java.nio.file.AccessDeniedException;
import java.util.Arrays;


@RestControllerAdvice
public class GlobalExceptionHandler {
    private final MeterRegistry meterRegistry;

    public GlobalExceptionHandler(MeterRegistry meterRegistry) {
        this.meterRegistry = meterRegistry;
    }

    private void recordException(Exception ex, HttpServletRequest request, ErrorCode code) {
        if (request == null || meterRegistry == null) {
            return;
        }
        meterRegistry.counter(
                "app_exception_total",
                "exception", ex.getClass().getSimpleName(),
                "uri", request.getRequestURI(),
                "method", request.getMethod(),
                "error_code", code.name()
        ).increment();
    }


    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseWrapper<Object> handleJsonParseError(HttpMessageNotReadableException ex, HttpServletRequest request) {
        String message = "Invalid request format";

        if (ex.getCause() instanceof JsonMappingException jsonEx) {
            if (jsonEx.getCause() instanceof InvalidFormatException formatEx) {
                if (formatEx.getTargetType().isEnum()) {
                    Object[] enumValues = formatEx.getTargetType().getEnumConstants();
                    message = String.format("Invalid value '%s' for %s. Valid values are: %s",
                            formatEx.getValue(),
                            formatEx.getTargetType().getSimpleName(),
                            Arrays.toString(enumValues));
                }
            }
        }
        recordException(ex, request, ErrorCode.RUNTIME_ERROR);
        return ResponseWrapper.error(ErrorCode.INVALID_REQUEST_BODY, message);
    }


    @ExceptionHandler(Exception.class)
    public ResponseWrapper<Object> handleAllExceptions(Exception ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.INTERNAL_SERVER_ERROR);
        return ResponseWrapper.error(ErrorCode.INTERNAL_SERVER_ERROR, ex.getMessage());
    }

    @ExceptionHandler(RuntimeException.class)
    public ResponseWrapper<Object> handleRuntimeException(RuntimeException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.RUNTIME_ERROR);
        return ResponseWrapper.error(ErrorCode.RUNTIME_ERROR, ex.getMessage());
    }

    @ExceptionHandler(ValidationException.class)
    public ResponseWrapper<Object> handleValidationException(ValidationException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.BAD_REQUEST);
        return ResponseWrapper.error(ErrorCode.BAD_REQUEST, ex.getMessage());
    }

    @ExceptionHandler(DataIntegrityViolationException.class)
    public ResponseWrapper<Object> handleDataIntegrityViolation(DataIntegrityViolationException ex) {
        Throwable rootCause = getRootCause(ex);
        String message = rootCause.getMessage();

        // Default message
        String userMessage = "Data integrity violation";

        // Detect and format FK constraint violations (PostgreSQL)
        if (message != null && message.contains("violates foreign key constraint")) {
            userMessage = ExceptionMessageUtil.extractForeignKeyDetail(message);
        }

        return ResponseWrapper.error(ErrorCode.BAD_REQUEST, userMessage, message);
    }


    private Throwable getRootCause(Throwable ex) {
        Throwable cause = ex.getCause();
        return (cause != null && cause.getCause() != null) ? cause.getCause() : ex;
    }


    @ExceptionHandler(IllegalArgumentException.class)
    public ResponseWrapper<Object> handleIllegalArgumentException(IllegalArgumentException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.INVALID_ARGUMENT);
        return ResponseWrapper.error(ErrorCode.INVALID_ARGUMENT, ex.getMessage());
    }

    @ExceptionHandler(EntityNotFoundException.class)
    public ResponseWrapper<Object> handleEntityNotFoundException(EntityNotFoundException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.ENTITY_NOT_FOUND);
        return ResponseWrapper.error(ErrorCode.ENTITY_NOT_FOUND, ex.getMessage());
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseWrapper<Object> handleValidationExceptions(MethodArgumentNotValidException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.VALIDATION_ERROR);
        return ResponseWrapper.error(ErrorCode.VALIDATION_ERROR,
                ex.getBindingResult().getFieldErrors().stream()
                        .map(error -> error.getField() + ": " + error.getDefaultMessage())
                        .toList()
                        .toArray(new String[0]));
    }

    @ExceptionHandler(BusinessException.class)
    public ResponseWrapper<Object> handleBusinessException(BusinessException ex, HttpServletRequest request) {
        ErrorCode code = ex.getCode();
        recordException(ex, request, code);
        return ResponseWrapper.error(code, ex.getMessage());
    }


    @ExceptionHandler(ConstraintViolationException.class)
    public ResponseWrapper<Object> handleConstraintViolationException(ConstraintViolationException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.CONSTRAINT_VIOLATION);
        return ResponseWrapper.error(ErrorCode.CONSTRAINT_VIOLATION,
                ex.getConstraintViolations().stream()
                        .map(ConstraintViolation::getMessage)
                        .toList().toArray(new String[0]));
    }

    @ExceptionHandler(NoHandlerFoundException.class)
    public ResponseWrapper<Object> handleNoHandlerFoundException(NoHandlerFoundException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.NO_HANDLER_FOUND);
        return ResponseWrapper.error(ErrorCode.NO_HANDLER_FOUND, ex.getMessage());
    }

    /**
     * Handles access denied exceptions.
     *
     * @param ex      the exception to handle
     * @param request the current HTTP request
     *
     * @return a response wrapper with an error message
     */
    @ExceptionHandler(AccessDeniedException.class)
    public ResponseWrapper<Object> handleAccessDeniedException(AccessDeniedException ex, HttpServletRequest request) {
        recordException(ex, request, ErrorCode.ACCESS_DENIED);
        return ResponseWrapper.error(ErrorCode.ACCESS_DENIED, ex.getMessage());
    }
}