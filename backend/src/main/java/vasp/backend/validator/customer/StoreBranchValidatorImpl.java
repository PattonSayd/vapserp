package vasp.backend.validator.customer;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import vasp.backend.dto.customer.storeBranch.StoreBranchCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.service.customer.StoreBranchService;

@RequiredArgsConstructor
@Slf4j
@Component
public class StoreBranchValidatorImpl implements StoreBranchValidator {

    @Autowired
    private StoreBranchService storeBranchService;

    @Override
    public void validate(StoreBranchCreateDto storeBranchCreateDto) {
        if (storeBranchService.existsByCode(storeBranchCreateDto.code())) {
            log.error("Store Branch with code '{}' already exists", storeBranchCreateDto.code());
            throw new AlreadyExistsException("Store Branch with code '" + storeBranchCreateDto.code() + "' already exists");
        }
    }
}
