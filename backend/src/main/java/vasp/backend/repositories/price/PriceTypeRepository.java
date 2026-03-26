package vasp.backend.repositories.price;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.price.PriceType;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface PriceTypeRepository extends BaseRepository<PriceType> {
    Optional<PriceType> findByName(String name);

    @Query("""
                select case
                         when p.expirationDate is null then false
                         when p.expirationDate <= CURRENT_TIMESTAMP then true
                         else false
                       end
                from PriceType p
                where p.id = :id
            """)
    boolean checkExpirationDateIsExpired(@Param("id") UUID id);
}
