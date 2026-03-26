package vasp.backend.validator.customer;

import vasp.backend.dto.customer.storeBranch.StoreBranchCreateDto;

public interface StoreBranchValidator {
    void validate(StoreBranchCreateDto storeBranchCreateDto);
}
