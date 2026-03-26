package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import vasp.backend.entities.ResponsibilityCenter;
import vasp.backend.repositories.ResponsibilityCenterRepository;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockResponsibilityCenterSeeder {
    private final ResponsibilityCenterRepository responsibilityCenterRepository;

    public void seedDefaultResponsibilityCenters() {
        try {
            if (responsibilityCenterRepository.count() == 0) {
                var rc1 = new ResponsibilityCenter();
                rc1.setName("Sales");
                responsibilityCenterRepository.save(rc1);

                var rc2 = new ResponsibilityCenter();
                rc2.setName("Support");
                responsibilityCenterRepository.save(rc2);

                var rc3 = new ResponsibilityCenter();
                rc3.setName("Development");
                responsibilityCenterRepository.save(rc3);

                log.info("Default responsibility centers seeded.");
            } else {
                log.info("Responsibility centers already exist. Skipping seeding.");
            }
        } catch (Exception e) {
            log.error("Error seeding mock responsibility centers: {}", e.getMessage());
        }
    }
}
