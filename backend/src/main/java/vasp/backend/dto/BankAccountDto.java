package vasp.backend.dto;

import vasp.backend.entities.BankAccount;
import vasp.backend.entities.CashAccount;

import java.util.UUID;

public record BankAccountDto(UUID id, String name) {

    public static BankAccountDto fromEntity(BankAccount entity) {
        return new BankAccountDto(entity.getId(), entity.getName());
    }

    public static BankAccount toEntity(String name) {
        BankAccount ba = new BankAccount();
        ba.setName(name);
        return ba;
    }

}
