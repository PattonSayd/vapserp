package vasp.backend.dto.customer;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.customer.AdditionalDetail;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;

import java.util.UUID;

public record AdditionalDetailCreateDto(@NotEmptyOrNull
                                        String detailKey,
                                        @NotEmptyOrNull
                                        String detailValue,
                                        UUID storeBranchId) {
    public static AdditionalDetail toEntity(AdditionalDetailCreateDto detail, Customer customer, StoreBranch storeBranch) {
        AdditionalDetail entity = new AdditionalDetail();
        entity.setDetailKey(detail.detailKey());
        entity.setDetailValue(detail.detailValue());
        entity.setCustomer(customer);
        entity.setStoreBranch(storeBranch);
        return entity;
    }
}
