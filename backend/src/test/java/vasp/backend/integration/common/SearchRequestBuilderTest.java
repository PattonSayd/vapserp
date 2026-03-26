package vasp.backend.integration.common;

import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SearchRequestDto;

import java.util.List;

public class SearchRequestBuilderTest {
    // ✅ Utility method (can be static)
    public static PaginationAndFilter build(List<SearchRequestDto> filters,
                                            PaginationAndFilter.GlobalOperator globalOperator) {
        PaginationAndFilter paginationAndFilter = new PaginationAndFilter();
        paginationAndFilter.setGlobalOperator(globalOperator);
        paginationAndFilter.setSearchRequestDto(filters);
        return paginationAndFilter;
    }
}
