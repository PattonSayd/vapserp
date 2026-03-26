import 'package:flutter/material.dart';

enum AccountType {
  // Müştəri və təchizatçı hesablarını əhatə edən ticari hesab.: 0
  tradeAccount(0),
  // Bank: 1
  bank(1),
  // CHCinsNo: 2
  // Xidmət
  service(2),
  // Kassa: 3
  cash(3),
  // Məsrəf: 4
  expence(4),
  // Əsas mühasibat hesabları: 5
  generalLegerAccount(5),
  // Personal: 6
  personnel(6),
  // Əsas Vəsait: 7
  fixedAsset(7),
  // İdxal: 8
  import(8),

  unknown(-1),
  stock(-1111);

  final int value;
  const AccountType(this.value);

  static AccountType fromValue(int value) {
    return AccountType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AccountType.unknown,
    );
  }

  String localize(BuildContext context) {
    return switch (this) {
      AccountType.tradeAccount => 'Ticarət hesabı',
      AccountType.bank => 'Bank',
      AccountType.service => 'Xidmət',
      AccountType.cash => 'Kassa',
      AccountType.expence => 'Məsrəf',
      AccountType.generalLegerAccount => 'Əsas mühasibat hesabları',
      AccountType.personnel => 'Personal',
      AccountType.fixedAsset => 'Əsas Vəsait',
      AccountType.import => 'İdxal',
      AccountType.unknown => 'Naməlum',
      AccountType.stock => 'Stok',
    };
  }
}
