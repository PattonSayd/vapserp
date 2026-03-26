package vasp.backend.exceptions;

import vasp.backend.enums.ErrorCode;

public class NotFoundException extends  BusinessException {
    public NotFoundException (String message) {
        super(ErrorCode.ENTITY_NOT_FOUND,message);
    }
}

