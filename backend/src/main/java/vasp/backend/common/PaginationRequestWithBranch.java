package vasp.backend.common;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.Setter;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;

import java.util.UUID;

@Getter
@Setter
@AllArgsConstructor
public class PaginationRequestWithBranch {
    private Integer page;
    private Integer size;
    private String changeToken;
    private UUID branchId;

    public PaginationRequestWithBranch() {
        this.page = 0;
        this.size = 100;
    }


    public static Pageable createPageable(PaginationRequestWithBranch request) {
        int page = request.getPage() != null ? request.getPage() : 0;
        int size = request.getSize() != null ? request.getSize() : 100;
        return PageRequest.of(page, size);
    }
}