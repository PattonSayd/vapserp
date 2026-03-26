package vasp.backend.repositories.common;


import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.entities.common.DocumentNumberSequence;

import java.util.Optional;

@Repository
public interface DocumentNumberSequenceRepository  extends JpaRepository<DocumentNumberSequence, Long> {

    Optional<DocumentNumberSequence> findBySerialAndDocumentType(String serial, String documentType);

    @Modifying
    @Query("UPDATE DocumentNumberSequence d SET d.lastNumber = d.lastNumber + 1 " +
            "WHERE d.serial = :serial AND d.documentType = :docType")
    int increment(@Param("serial") String serial, @Param("docType") String documentType);

    @Query("SELECT d.lastNumber FROM DocumentNumberSequence d " +
            "WHERE d.serial = :serial AND d.documentType = :docType")
    Long getLastNumber(@Param("serial") String serial, @Param("docType") String documentType);


}
