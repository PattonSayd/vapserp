package vasp.backend.repositories.customer;

import org.springframework.data.jpa.repository.JpaRepository;
import vasp.backend.entities.customer.AdditionalDetailKey;

import java.util.UUID;

public interface AdditionalDetailKeyRepository extends JpaRepository<AdditionalDetailKey, UUID> {
    boolean existsByKeyName(String keyName);

    boolean existsByKeyNameAndIdNot(String keyName, UUID id);
}
