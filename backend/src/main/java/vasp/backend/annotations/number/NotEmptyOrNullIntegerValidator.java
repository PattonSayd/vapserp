package vasp.backend.annotations.number;

import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

public class NotEmptyOrNullIntegerValidator implements ConstraintValidator<NotNullInteger, Integer> {

    @Override
    public void initialize(NotNullInteger constraintAnnotation) {
    }

    @Override
    public boolean isValid(Integer value, ConstraintValidatorContext context) {
        return value != null;
    }
}
