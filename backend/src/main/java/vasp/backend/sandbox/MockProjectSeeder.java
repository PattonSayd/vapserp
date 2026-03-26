package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import vasp.backend.repositories.ProjectRepository;

@Slf4j
@Service
@RequiredArgsConstructor
public class MockProjectSeeder {
    private final ProjectRepository projectRepository;

    public void seedDefaultProjects() {
        try {
            if (projectRepository.count() == 0) {
                var project1 = new vasp.backend.entities.Project();
                project1.setName("Project Alpha");
                project1.setDescription("Description for Project Alpha");
                projectRepository.save(project1);

                var project2 = new vasp.backend.entities.Project();
                project2.setName("Project Beta");
                project2.setDescription("Description for Project Beta");
                projectRepository.save(project2);

                log.info("Default projects seeded.");
            } else {
                log.info("Projects already exist. Skipping seeding.");
            }
        } catch (Exception e) {
            log.error("Error seeding mock project: {}", e.getMessage());
        }
    }
}
