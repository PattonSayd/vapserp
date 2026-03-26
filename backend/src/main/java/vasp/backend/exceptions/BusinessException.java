package vasp.backend.exceptions;

import vasp.backend.enums.ErrorCode;

public abstract class BusinessException extends RuntimeException {
    private final ErrorCode code;

    protected BusinessException(ErrorCode errorCode,String message) {
        super(message);
        this.code = errorCode;
    }
    public ErrorCode getCode() { return code; }
}
