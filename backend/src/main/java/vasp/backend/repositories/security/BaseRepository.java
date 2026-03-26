package vasp.backend.repositories.security;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.NoRepositoryBean;
import org.springframework.data.repository.query.Param;
import vasp.backend.entities.BaseEntity;

import java.util.List;
import java.util.UUID;

/**
 * Base repository interface for all repositories.
 * Provides common CRUD operations for all entities extending BaseEntity.
 *
 * @param <T> Entity type extending BaseEntity
 */
@NoRepositoryBean
public interface BaseRepository<T extends BaseEntity> extends JpaRepository<T, UUID>, JpaSpecificationExecutor<T> {


    //region ----------------------DELETE------------------------

    /* Soft delete implementation */
    @Modifying
    @Query("UPDATE #{#entityName} e SET e.deleted = true WHERE e.id = ?1")
    void softDeleteById(UUID id);

    // Override delete to prevent hard delete
    @Override
    default void delete(T entity) {
        softDeleteById(entity.getId()); // Redirect to soft delete
    }

    // Override deleteById to prevent hard delete
    @Override
    default void deleteById(UUID id) {
        softDeleteById(id); // Redirect to soft delete
    }

    // Override deleteAll to prevent hard delete
    @Override
    default void deleteAll(Iterable<? extends T> entities) {
        entities.forEach(entity -> softDeleteById(entity.getId()));
    }

    // Override deleteAll to prevent hard delete
    @Override
    default void deleteAll() {
        findAll().forEach(entity -> softDeleteById(entity.getId()));
    }

    // Override deleteAllById to prevent hard delete
    @Override
    default void deleteAllById(Iterable<? extends UUID> ids) {
        ids.forEach(this::softDeleteById);
    }

    //endregion

}