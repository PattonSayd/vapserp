import { toast } from "react-toastify";

export interface IApiError {
  code: number;
  title: string;
  message: string;
  description: string;
  exampleScenario: string;
  suggestedSolution: string;
}

const errorMessages = {
  errors: [
    {
      code: 1001,
      title: "Validation Error",
      description: "A field validation failed.",
      exampleScenario: 'email="" passed empty.',
      suggestedSolution: "Add validation checks before sending.",
    },
    {
      code: 2001,
      title: "Authentication Failed",
      description: "Authentication process failed.",
      exampleScenario: "Wrong password provided.",
      suggestedSolution: "Double-check credentials.",
    },
    {
      code: 2002,
      title: "Token Expired",
      description: "Token validity ended.",
      exampleScenario: "Token expired during API call.",
      suggestedSolution: "Refresh token or re-login.",
    },
    {
      code: 2003,
      title: "Invalid Token",
      description: "Token is malformed or invalid.",
      exampleScenario: "Sending Bearer abcd not matching format.",
      suggestedSolution: "Use valid JWT or access token.",
    },
    {
      code: 2004,
      title: "Role Not Found",
      description: "Role is undefined.",
      exampleScenario: "Assigning role SUPER_ADMIN not configured.",
      suggestedSolution: "Ensure role exists before assignment.",
    },
    {
      code: 2005,
      title: "Access Denied",
      description: "User lacks permission.",
      exampleScenario: "Normal user calling /admin/stats.",
      suggestedSolution: "Check user’s role and permissions.",
    },
    {
      code: 2006,
      title: "Unauthorized",
      description: "Request not authenticated.",
      exampleScenario: "Missing Authorization header.",
      suggestedSolution: "Include valid authentication header.",
    },
    {
      code: 2007,
      title: "Invalid Credentials",
      description: "Wrong login details provided.",
      exampleScenario: "Invalid username/password combo.",
      suggestedSolution: "Verify credentials & retry.",
    },
    {
      code: 3001,
      title: "User Not Found",
      description: "Requested user missing.",
      exampleScenario: "/users/999 does not exist.",
      suggestedSolution: "Check if user exists.",
    },
    {
      code: 3002,
      title: "Tenant Not Found",
      description: "Tenant ID not found.",
      exampleScenario: "/tenants/500 invalid ID.",
      suggestedSolution: "Validate tenant before request.",
    },
    {
      code: 3003,
      title: "Record Not Found",
      description: "Record missing in DB.",
      exampleScenario: "Searching invoice id that doesn’t exist.",
      suggestedSolution: "Confirm record availability.",
    },
    {
      code: 3004,
      title: "Resource Not Accessible",
      description: "Resource cannot be accessed.",
      exampleScenario: "File locked by another process.",
      suggestedSolution: "Verify access rights & state.",
    },
    {
      code: 3005,
      title: "File Not Found",
      description: "File missing.",
      exampleScenario: "Download /files/abc.pdf but doesn’t exist.",
      suggestedSolution: "Check file existence.",
    },
    {
      code: 4001,
      title: "Duplicate Record",
      description: "Record already exists.",
      exampleScenario: "Inserting duplicate email in users.",
      suggestedSolution: "Add uniqueness checks.",
    },
    {
      code: 4002,
      title: "Operation Not Allowed",
      description: "Operation restricted.",
      exampleScenario: "Deleting active subscription plan.",
      suggestedSolution: "Restrict invalid operations.",
    },
    {
      code: 4003,
      title: "Business Rule Violation",
      description: "Business constraint broken.",
      exampleScenario: "Assigning duplicate roles.",
      suggestedSolution: "Follow business rules strictly.",
    },
    {
      code: 4004,
      title: "Quota Exceeded",
      description: "Resource quota exceeded.",
      exampleScenario: "User exceeded API call limits.",
      suggestedSolution: "Apply rate limiting & monitoring.",
    },
    {
      code: 4005,
      title: "Dependency Exists",
      description: "Record has dependency.",
      exampleScenario: "Deleting parent record with children.",
      suggestedSolution: "Remove dependencies first.",
    },
    {
      code: 4006,
      title: "Already Exist",
      description: "Record already exists.",
      exampleScenario: "Inserting duplicate email in users.",
      suggestedSolution: "Add uniqueness checks.",
    },
    {
      code: 5001,
      title: "Internal Server Error",
      description: "General server failure.",
      exampleScenario: "NullPointerException thrown.",
      suggestedSolution: "Log error & notify dev team.",
    },
    {
      code: 5002,
      title: "Database Connection Error",
      description: "DB unavailable.",
      exampleScenario: "SQL connection refused.",
      suggestedSolution: "Retry & contact DBA.",
    },
    {
      code: 5003,
      title: "Service Unavailable",
      description: "Service down temporarily.",
      exampleScenario: "Downstream service not reachable.",
      suggestedSolution: "Retry after delay.",
    },
    {
      code: 5004,
      title: "Request Timeout",
      description: "Request took too long.",
      exampleScenario: "DB query exceeded 30s.",
      suggestedSolution: "Optimize query or increase timeout.",
    },
    {
      code: 5005,
      title: "Configuration Error",
      description: "Invalid/missing config.",
      exampleScenario: "Missing DB connection string.",
      suggestedSolution: "Fix configuration.",
    },
    {
      code: 5006,
      title: "Runtime Error",
      description: "Unexpected runtime exception.",
      exampleScenario: "Null pointer in business logic.",
      suggestedSolution: "Add exception handling.",
    },
    {
      code: 5007,
      title: "Invalid Argument",
      description: "Bad parameter passed.",
      exampleScenario: "Passing negative page size.",
      suggestedSolution: "Validate arguments before call.",
    },
    {
      code: 6001,
      title: "Unknown API Endpoint",
      description: "Endpoint does not exist.",
      exampleScenario: "/api/v2/unknown.",
      suggestedSolution: "Fix endpoint path.",
    },
    {
      code: 6002,
      title: "Invalid HTTP Method",
      description: "Wrong request method.",
      exampleScenario: "POST used instead of GET.",
      suggestedSolution: "Use correct method per spec.",
    },
    {
      code: 6003,
      title: "Unsupported Media Type",
      description: "Media type not supported.",
      exampleScenario: "Sending text/plain instead of application/json.",
      suggestedSolution: "Set correct Content-Type.",
    },
    {
      code: 6004,
      title: "Request Payload Too Large",
      description: "Payload exceeded size limit.",
      exampleScenario: "Uploading 500MB file when limit is 50MB.",
      suggestedSolution: "Compress or split request.",
    },
    {
      code: 6005,
      title: "Bad Request",
      description: "Invalid request format.",
      exampleScenario: "Missing braces in JSON.",
      suggestedSolution: "Fix request payload.",
    },
    {
      code: 6006,
      title: "Entity Not Found",
      description: "Entity missing.",
      exampleScenario: "Product ID not existing.",
      suggestedSolution: "Verify entity presence.",
    },
    {
      code: 6007,
      title: "No Handler Found",
      description: "No endpoint handler.",
      exampleScenario: "Hitting an undefined mapping.",
      suggestedSolution: "Check routes.",
    },
    {
      code: 6008,
      title: "Constraint Violation",
      description: "Constraint broken.",
      exampleScenario: "Unique index violated.",
      suggestedSolution: "Ensure DB constraints are respected.",
    },
    {
      code: 9001,
      title: "Unknown Error",
      description: "Undefined error.",
      exampleScenario: "Unexpected crash.",
      suggestedSolution: "Log and analyze root cause.",
    },
    {
      code: 9002,
      title: "Third Party Service Error",
      description: "External dependency failed.",
      exampleScenario: "Payment gateway down.",
      suggestedSolution: "Retry or contact vendor.",
    },
    {
      code: 9003,
      title: "Integration Failure",
      description: "API integration error.",
      exampleScenario: "Invalid mapping in external API call.",
      suggestedSolution: "Debug integration logic.",
    },
    {
      code: 9004,
      title: "Network Error",
      description: "Network issue occurred.",
      exampleScenario: "Connection reset by peer.",
      suggestedSolution: "Retry after stable connection.",
    },
    {
      code: 9005,
      title: "Unexpected Exception",
      description: "Unhandled exception.",
      exampleScenario: "Index out of bounds error.",
      suggestedSolution: "Add global exception handler.",
    },
    {
      code: 9006,
      title: "Error",
      description: "General error.",
      exampleScenario: "Catch-all error response.",
      suggestedSolution: "Investigate issue.",
    },
  ],
};
export const handleApiError = (error: IApiError) => {
  const matchedError = errorMessages.errors.find((e) => e.code === +error.code);

  if (matchedError) {
    toast.error(matchedError.description);
  } else if (error?.message) {
    toast.error(error.message);
  } else {
    toast.error("An unexpected error occurred.");
  }
};
