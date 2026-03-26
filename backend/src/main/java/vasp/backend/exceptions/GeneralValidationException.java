package vasp.backend.exceptions;

import vasp.backend.enums.ErrorCode;

public class GeneralValidationException extends BusinessException {
    public GeneralValidationException(String message) {
        super(ErrorCode.VALIDATION_ERROR, message);
    }
}
