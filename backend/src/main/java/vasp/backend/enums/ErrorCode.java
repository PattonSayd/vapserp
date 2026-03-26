package vasp.backend.enums;

import lombok.Getter;

@Getter
/*
 * ErrorCode is an enumeration representing various error codes used in the application.
 * Each error code has a unique string identifier and a default message.
 * The messages can be localized using the MessageUtils class.
 */
public enum ErrorCode {

    /*
     * 1xxx - Validation Errors
     * 2xxx - Token,Role Errors
     * 3xxx - Not Found,Access Errors
     * 4xxx - Business Logic Errors
     * 5xxx - System Errors
     * 6xxx - General Errors
     * 9xxx - Other,Unknown Errors
     * */

    // 1xxx - Validation Errors
    VALIDATION_ERROR("1001", "Validation Error"),
    OTP_ERROR("1002", "OTP Error"),

    // 2xxx - Token,Role Errors
    AUTHENTICATION_FAILED("2001", "Authentication Failed"),
    TOKEN_EXPIRED("2002", "Token Expired"),
    TOKEN_INVALID("2003", "Invalid Token"),
    ROLE_NOT_FOUND("2004", "Role Not Found"),
    ACCESS_DENIED("2005", "Access Denied"),
    UNAUTHORIZED("2006", "Unauthorized"),
    INVALID_CREDENTIALS("2007", "Invalid Credentials"),

    // 3xxx - Not Found,Access Errors
    USER_NOT_FOUND("3001", "User Not Found"),
    TENANT_NOT_FOUND("3002", "Tenant Not Found"),
    RECORD_NOT_FOUND("3003", "Record Not Found"),
    RESOURCE_NOT_ACCESSIBLE("3004", "Resource Not Accessible"),
    FILE_NOT_FOUND("3005", "File Not Found"),

    // 4xxx - Business Logic Errors
    DUPLICATE_RECORD("4001", "Duplicate Record"),
    OPERATION_NOT_ALLOWED("4002", "Operation Not Allowed"),
    BUSINESS_RULE_VIOLATION("4003", "Business Rule Violation"),
    QUOTA_EXCEEDED("4004", "Quota Exceeded"),
    DEPENDENCY_EXISTS("4005", "Dependency Exists"),
    ALREADY_EXISTS("4006", "Already Exist"),
    // 5xxx - System Errors
    INTERNAL_SERVER_ERROR("5001", "Internal Server Error"),
    DATABASE_CONNECTION_ERROR("5002", "Database Connection Error"),
    SERVICE_UNAVAILABLE("5003", "Service Unavailable"),
    TIMEOUT_ERROR("5004", "Request Timeout"),
    CONFIGURATION_ERROR("5005", "Configuration Error"),
    RUNTIME_ERROR("5006", "Runtime Error"),
    INVALID_ARGUMENT("5007", "Invalid Argument"),
    INVALID_REQUEST_BODY("5008", "Invalid Request Body"),

    // 6xxx - General Errors
    UNKNOWN_ENDPOINT("6001", "Unknown API Endpoint"),
    INVALID_REQUEST_METHOD("6002", "Invalid HTTP Method"),
    UNSUPPORTED_MEDIA_TYPE("6003", "Unsupported Media Type"),
    REQUEST_TOO_LARGE("6004", "Request Payload Too Large"),
    BAD_REQUEST("6005", "Bad Request"),
    ENTITY_NOT_FOUND("6006", "Entity Not Found"),
    NO_HANDLER_FOUND("6007", "No Handler Found"),
    CONSTRAINT_VIOLATION("6008", "Constraint Violation"),

    // 9xxx - Other,Unknown Errors
    UNKNOWN_ERROR("9001", "Unknown Error"),
    THIRD_PARTY_SERVICE_ERROR("9002", "Third Party Service Error"),
    INTEGRATION_FAILURE("9003", "Integration Failure"),
    NETWORK_ERROR("9004", "Network Error"),
    UNEXPECTED_EXCEPTION("9005", "Unexpected Exception"),
    ERROR("9006", "Error");


    private final String code;
    private final String message;

    /**
     * Constructor for ErrorCode enum.
     *
     * @param code    the unique error code
     * @param message the default message associated with the error code
     */
    ErrorCode(String code, String message) {
        this.code = code;
        this.message = message;
    }

    /**
     * Error codes documentation link.
     *
     * @return a URL pointing to the error codes documentation
     */
    public String getType() {
        String codeId = code.charAt(0) + "xxx";
        return String.format("https://gitlab.vaps.uk/root/vapserp/-/wikis/Home/errors#%s", codeId);
    }
}
