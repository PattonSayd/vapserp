package vasp.backend.repositories.customer;

import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.customer.Customer;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.UUID;

@Repository
public interface CustomerRepository extends BaseRepository<Customer>, JpaSpecificationExecutor<Customer> {

    List<Customer> findAll();

    boolean existsByName(String name);

    boolean existsByCode(String name);
}
