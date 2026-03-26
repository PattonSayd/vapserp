package vasp.backend.repositories.customer;

import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.customer.Address;
import vasp.backend.repositories.security.BaseRepository;

import java.util.UUID;

@Repository
public interface AddressRepository extends BaseRepository<Address> {

    @Query("SELECT COALESCE(MAX(a.addressNo), 0) + 1 FROM Address a WHERE a.customer.id=:id")
    int getNextAddressNoByCustomerId(UUID id);
}
