package vasp.backend.core.stock;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.test.context.ActiveProfiles;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.repositories.stock.color.ColorRepository;

import java.time.Instant;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
@ActiveProfiles("test")
class ColorRepositoryIT {

    @Autowired
    private ColorRepository colorRepository;

    @Test
    void insert_color_real_h2_success() {
        Color c = new Color();
        c.setName("Crimson Red");
        c.setHexCode("#DC143C");
        c.setCreatedAt(Instant.now());

        Color saved = colorRepository.save(c);

        assertThat(saved.getId()).isNotNull();
        assertThat(colorRepository.existsByName("Crimson Red")).isTrue();
    }
}
