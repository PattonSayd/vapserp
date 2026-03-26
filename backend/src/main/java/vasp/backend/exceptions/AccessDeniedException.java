package vasp.backend.exceptions;

import vasp.backend.enums.ErrorCode;

public class AccessDeniedException extends BusinessException {
    public AccessDeniedException(String message) {
        super(ErrorCode.ACCESS_DENIED, message);
    }
}
