package vasp.backend.service.customer;

import org.springframework.stereotype.Service;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.customer.AdditionalDetailKey;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.customer.AdditionalDetailKeyRepository;

import java.util.List;
import java.util.UUID;

@Service
public class AdditionalDetailKeyService {
    private final AdditionalDetailKeyRepository additionalDetailKeyRepository;

    public AdditionalDetailKeyService(AdditionalDetailKeyRepository additionalDetailKeyRepository) {
        this.additionalDetailKeyRepository = additionalDetailKeyRepository;
    }

    public List<NamedRef> getAllDistinctKeys() {
        return additionalDetailKeyRepository.findAll().stream()
                .map(ad -> new NamedRef(ad.getId(), ad.getKeyName()))
                .distinct()
                .toList();
    }

    public boolean deleteById(UUID id) {
        additionalDetailKeyRepository.deleteById(id);
        return !additionalDetailKeyRepository.existsById(id);
    }

    public NamedRef getById(UUID id) {
        return additionalDetailKeyRepository.findById(id)
                .map(ad -> new NamedRef(ad.getId(), ad.getKeyName()))
                .orElseThrow(() -> new NotFoundException("Additional Detail Key not found"));
    }

    public NamedRef create(String keyName) {
        boolean exists = additionalDetailKeyRepository.existsByKeyName(keyName);
        if (exists) {
            throw new AlreadyExistsException("Key name already exists");
        }

        AdditionalDetailKey newKey = new AdditionalDetailKey();
        newKey.setKeyName(keyName);

        var additionalDetailKey = additionalDetailKeyRepository.save(newKey);
        return new NamedRef(additionalDetailKey.getId(), additionalDetailKey.getKeyName());
    }

    public NamedRef update(UUID id, String keyName) {
        var additionalDetailKey = additionalDetailKeyRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("Additional Detail Key not found"));

        boolean exists = additionalDetailKeyRepository.existsByKeyNameAndIdNot(keyName, id);
        if (exists) {
            throw new AlreadyExistsException("Key name already exists");
        }

        additionalDetailKey.setKeyName(keyName);
        var updatedKey = additionalDetailKeyRepository.save(additionalDetailKey);
        return new NamedRef(updatedKey.getId(), updatedKey.getKeyName());
    }
}
