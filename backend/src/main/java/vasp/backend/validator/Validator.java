package vasp.backend.validator;

public interface Validator<T> {
    void validate(T dto);
}
