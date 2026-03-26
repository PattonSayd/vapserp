package vasp.backend.exceptions;

import vasp.backend.enums.ErrorCode;

public class AlreadyExistsException extends BusinessException {
    public AlreadyExistsException(String message) {
        super(ErrorCode.ALREADY_EXISTS,message);
    }
}