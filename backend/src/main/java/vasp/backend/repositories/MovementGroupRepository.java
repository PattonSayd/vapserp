package vasp.backend.repositories;

import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.movement.MovementGroup;
import vasp.backend.entities.stock.Stock;
import vasp.backend.repositories.security.BaseRepository;

import java.util.Optional;

@Repository
public interface MovementGroupRepository  extends BaseRepository<MovementGroup> {
    boolean existsByName(String name);



    @Query(value = "SELECT * FROM movement_groups ORDER BY RANDOM() LIMIT 1", nativeQuery = true)
    Optional<MovementGroup> findRandomMovement();

}
