package vasp.backend.repositories.customer;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.customer.CustomerMainGroup;
import vasp.backend.entities.customer.CustomerSubGroup;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface CustomerSubGroupRepository extends BaseRepository<CustomerSubGroup> {
    boolean existsByNameIgnoreCase(String name);

    @Query("SELECT s.mainGroup FROM CustomerSubGroup s WHERE s.id = :subGroupId")
    Optional<CustomerMainGroup> findMainGroupBySubGroupId(@Param("subGroupId") UUID subGroupId);
}
