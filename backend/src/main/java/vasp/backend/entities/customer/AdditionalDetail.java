package vasp.backend.entities.customer;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;

@Entity
@Getter
@Setter
@Table(name = "additional_details", uniqueConstraints = @UniqueConstraint(
        name = "uk_customer_store_detail_key",
        columnNames = {"customer_id", "store_branch_id", "detail_key"}
))
public class AdditionalDetail extends BaseEntity {

    @Column(length = 50)
    private String detailKey;

    @Column(length = 500)
    private String detailValue;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "customer_id")
    private Customer customer;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "store_branch_id")
    private StoreBranch storeBranch;
}
