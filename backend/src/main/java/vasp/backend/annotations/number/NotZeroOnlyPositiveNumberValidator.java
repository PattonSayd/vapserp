package vasp.backend.annotations.number;

import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

import java.math.BigDecimal;


public class NotZeroOnlyPositiveNumberValidator implements ConstraintValidator<NotZeroPositiveNumber, Number> {

    @Override
    public boolean isValid(Number value, ConstraintValidatorContext context) {
        if (value == null) {
            return false;
        }

        if (value instanceof BigDecimal bigDecimal) {
            return bigDecimal.compareTo(BigDecimal.ZERO) > 0;
        }

        // ✅ Works for Double, Float, Integer, Long, etc.
        return value.doubleValue() > 0;
    }
}
