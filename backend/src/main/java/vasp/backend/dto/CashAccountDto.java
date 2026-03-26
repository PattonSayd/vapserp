package vasp.backend.dto;

import vasp.backend.entities.CashAccount;

import java.util.UUID;

public record CashAccountDto(UUID id,String name) {

    public static CashAccountDto fromEntity(CashAccount entity) {
        return new CashAccountDto(entity.getId(), entity.getName());
    }

    public static CashAccount toEntity(String name) {
        CashAccount ca = new CashAccount();
        ca.setName(name);
        return ca;
    }

}
