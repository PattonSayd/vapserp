package vasp.backend.common;

import org.springframework.stereotype.Service;
import vasp.backend.entities.common.DocumentNumberSequence;
import vasp.backend.repositories.common.DocumentNumberSequenceRepository;

@Service
public class DocumentNumberService {

    private final DocumentNumberSequenceRepository repo;

    public DocumentNumberService(DocumentNumberSequenceRepository repo) {
        this.repo = repo;
    }

    public Long getNextNumber(String serial, String docType) {
        // Step 1: Ensure the row exists
        repo.findBySerialAndDocumentType(serial, docType)
                .orElseGet(() -> {
                    DocumentNumberSequence seq = new DocumentNumberSequence();
                    seq.setSerial(serial);
                    seq.setDocumentType(docType);
                    seq.setLastNumber(0L);
                    return repo.save(seq);
                });

        // Step 2: Increment atomically
        repo.increment(serial, docType);

        // Step 3: Return new value
        return repo.getLastNumber(serial, docType);
    }
}
