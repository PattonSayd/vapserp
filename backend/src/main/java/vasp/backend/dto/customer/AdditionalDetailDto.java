package vasp.backend.dto.customer;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.customer.AdditionalDetail;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;

import java.util.UUID;

public record AdditionalDetailDto(
        UUID id,
        @NotEmptyOrNull
        String detailKey,
        @NotEmptyOrNull
        String detailValue,
        NamedRef customer,
        NamedRef storeBranch,
        AuditableDtoImpl auditable) {

    public static AdditionalDetailDto fromEntity(AdditionalDetail additionalDetail) {
        return new AdditionalDetailDto(
                additionalDetail.getId(),
                additionalDetail.getDetailKey(),
                additionalDetail.getDetailValue(),
                additionalDetail.getCustomer() != null ? new NamedRef(additionalDetail.getCustomer().getId(), additionalDetail.getCustomer().getName()) : null,
                additionalDetail.getStoreBranch() != null ? new NamedRef(additionalDetail.getStoreBranch().getId(), additionalDetail.getStoreBranch().getName()) : null,
                AuditableMapper.fromEntity(additionalDetail)
        );
    }

    public static AdditionalDetail toEntity(AdditionalDetailDto dto, Customer customer, StoreBranch storeBranch) {
        AdditionalDetail additionalDetail = new AdditionalDetail();
        additionalDetail.setId(dto.id());
        additionalDetail.setDetailKey(dto.detailKey());
        additionalDetail.setDetailValue(dto.detailValue());
        additionalDetail.setCustomer(customer);
        additionalDetail.setStoreBranch(storeBranch);
        return additionalDetail;
    }
}
