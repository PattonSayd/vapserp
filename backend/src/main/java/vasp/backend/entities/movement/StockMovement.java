package vasp.backend.entities.movement;

import jakarta.persistence.*;
import lombok.*;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.customer.StoreBranch;
import vasp.backend.enums.movement.AccountType;
import vasp.backend.enums.movement.StockDocumentType;

import java.time.LocalDate;
import java.util.List;

@Entity
@Table(
        name = "stock_movements",
        indexes = {
                @Index(
                        name = "idx_stock_movements_doc_serial_number_type",
                        columnList = "smv_document_serial, smv_document_number, smv_document_type"
                )
        },
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "uq_stock_movements_doc",
                        columnNames = {"smv_document_serial", "smv_document_number", "smv_document_type"}
                )
        }
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class StockMovement extends BaseEntity {

    @Column(name = "smv_doc_date", nullable = false)
    private LocalDate docDate;

    @Column(name = "smv_document_serial", length = 4, nullable = false)
    private String documentSerial;

    @Column(name = "smv_document_number")
    private Long documentNumber;

    @Version
    @Column(name = "smv_version_number", nullable = false)
    private Integer versionNumber;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_movement_group_code1")
    private MovementGroup movementGroupCode1;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_movement_group_code2")
    private MovementGroup movementGroupCode2;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_movement_group_code3")
    private MovementGroup movementGroupCode3;


    @Column(name = "smv_external_document_number")
    private String externalDocumentNumber;

    @Column(name = "smv_external_document_date")
    private LocalDate externalDocumentDate;

    @Column(name = "smv_is_return", nullable = false)
    private boolean isReturn = false;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "smv_account_type")
    private AccountType accountType = AccountType.TRADE_ACCOUNT;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_account_id")
    private Customer account;             // FK -> Accounts

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "smv_branch_id")
    private StoreBranch branch;             // FK -> Accounts

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "smv_document_type", nullable = false)
    private StockDocumentType documentType;

    @OneToMany(mappedBy = "stockMovement", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<StockMovementLine> lines;
}
