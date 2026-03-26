package vasp.backend.sandbox;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import vasp.backend.entities.customer.AdditionalDetailKey;
import vasp.backend.repositories.customer.AdditionalDetailKeyRepository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockAdditionalDetailKeySeeder {
    private final AdditionalDetailKeyRepository additionalDetailKeyRepository;


    @Transactional
    public void seedSimpleData() {
        Map<String, Object> result = new HashMap<>();
        Logger log = LoggerFactory.getLogger(getClass());
        try {
            if (additionalDetailKeyRepository.count() == 0) {
                AdditionalDetailKey telefon1 = new AdditionalDetailKey();
                telefon1.setKeyName("Telefon 1");

                AdditionalDetailKey telefon2 = new AdditionalDetailKey();
                telefon2.setKeyName("Telefon 2");

                AdditionalDetailKey fax = new AdditionalDetailKey();
                fax.setKeyName("Fax");

                AdditionalDetailKey email = new AdditionalDetailKey();
                email.setKeyName("E-mail");

                AdditionalDetailKey webSite = new AdditionalDetailKey();
                webSite.setKeyName("Web");

                AdditionalDetailKey mobil1 = new AdditionalDetailKey();
                mobil1.setKeyName("Mobil1");

                AdditionalDetailKey mobil2 = new AdditionalDetailKey();
                mobil2.setKeyName("Mobil2");

                additionalDetailKeyRepository.saveAll(List.of(telefon1, telefon2, fax, email, webSite, mobil1, mobil2));
            }
        } catch (Exception e) {
            log.error("Error seeding mock additional detail keys: {}", e.getMessage());
        }
    }
}
