package vasp.backend.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/test")
public class DelayTestController {

    @GetMapping("/delay")
    public ResponseEntity<String> delay(@RequestParam(name = "ms", defaultValue = "2000") long ms) {
        long start = System.currentTimeMillis();
        try {
            if (ms < 0) {
                ms = 0;
            }
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return ResponseEntity.internalServerError().body("Interrupted");
        }
        long took = System.currentTimeMillis() - start;
        return ResponseEntity.ok("Slept for ~" + took + " ms");
    }
}
