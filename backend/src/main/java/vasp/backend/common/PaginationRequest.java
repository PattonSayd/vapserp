package vasp.backend.common;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.Setter;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;

@Getter
@Setter
@AllArgsConstructor
public class PaginationRequest {
    private Integer page;
    private Integer size;
    private String changeToken;

    public PaginationRequest() {
        this.page = 0;
        this.size = 100;
    }

    public Pageable createPageable() {
        int page = this.getPage() != null ? this.getPage() : 0;
        int size = this.getSize() != null ? this.getSize() : 100;
        return PageRequest.of(page, size);
    }

    public static Pageable createPageable(PaginationRequest request) {
        int page = request.getPage() != null ? request.getPage() : 0;
        int size = request.getSize() != null ? request.getSize() : 100;
        return PageRequest.of(page, size);
    }
}