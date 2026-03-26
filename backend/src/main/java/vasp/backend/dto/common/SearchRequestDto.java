package vasp.backend.dto.common;


import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class SearchRequestDto {
        private String column;
        private String value;
        private SearchOperator operator;

        public SearchRequestDto(String name, SearchOperator searchOperator, String colorGroupName) {

                this.column = name;
                this.operator = searchOperator;
                this.value = colorGroupName;
        }

        public SearchRequestDto() {

        }

        public enum SearchOperator {
                EQUAL,
                LIKE,
                IN ,
                GREATER_THAN,
                LESS_THAN,
                BETWEEN,
                NOT_EQUAL,
                NOT_IN,
                NOT_LIKE
        }
}
