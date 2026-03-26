enum DomainExceptionType {
  // 1xxx — Validation
  validationError(1001),

  // 2xxx — Token & Role Errors
  authenticationFailed(2001),
  tokenExpired(2002),
  invalidToken(2003),
  roleNotFound(2004),
  accessDenied(2005),
  unauthorized(2006),
  invalidCredentials(2007),

  // 3xxx — Not Found & Access Errors
  userNotFound(3001),
  tenantNotFound(3002),
  recordNotFound(3003),
  resourceNotAccessible(3004),
  fileNotFound(3005),

  // 4xxx — Business Logic Errors
  duplicateRecord(4001),
  operationNotAllowed(4002),
  businessRuleViolation(4003),
  quotaExceeded(4004),
  dependencyExists(4005),

  // 5xxx — System Errors
  internalServerError(5001),
  databaseConnectionError(5002),
  serviceUnavailable(5003),
  requestTimeout(5004),
  configurationError(5005),
  runtimeError(5006),
  invalidArgument(5007),

  // 6xxx — General Errors
  unknownApiEndpoint(6001),
  invalidHttpMethod(6002),
  unsupportedMediaType(6003),
  requestPayloadTooLarge(6004),
  badRequest(6005),
  entityNotFound(6006),
  noHandlerFound(6007),
  constraintViolation(6008),

  // 9xxx — Other & Unknown Errors
  unknownError(9001),
  thirdPartyServiceError(9002),
  integrationFailure(9003),
  networkError(9004),
  unexpectedException(9005),
  generalError(9006),

  // fallback
  unknown(9999);

  const DomainExceptionType(this.code);

  final int code;

  static DomainExceptionType fromCode(int errorCode) {
    return DomainExceptionType.values.firstWhere(
      (e) => e.code == errorCode,
      orElse: () => DomainExceptionType.unknown,
    );
  }
}
