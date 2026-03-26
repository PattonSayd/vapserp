package vasp.backend.entities.purchasing;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.BaseEntity;

@Getter
@Setter
@Entity
@Table(name = "fixed_assets_accounting_group")
public class FixedAssetsAccountingGroup extends BaseEntity {
    @Column(name = "fag_name", length = 100, nullable = false)
    private String name;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "fag_fixed_asset_account_code", nullable = false)
    private AccountingAccount fixedAssetAccount;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "fag_depreciation_expense_account_code", nullable = false)
    private AccountingAccount depreciationExpenseAccount;

    @ManyToOne(fetch = FetchType.LAZY, optional = false, cascade = CascadeType.ALL)
    @JoinColumn(name = "fag_sales_profit_account_code", nullable = false)
    private AccountingAccount salesProfitAccount;
}