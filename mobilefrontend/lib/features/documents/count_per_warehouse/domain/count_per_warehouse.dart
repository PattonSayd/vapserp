import 'package:equatable/equatable.dart';

class CountPerWarehouse with EquatableMixin {
  final String id;
  final String name;
  final double totalIn;
  final double totalOut;
  final double balance;

  const CountPerWarehouse({
    required this.id,
    required this.name,
    required this.totalIn,
    required this.totalOut,
    required this.balance,
  });

  @override
  List<Object?> get props => [id, name, totalIn, totalOut, balance];

  CountPerWarehouse copyWith({
    String? id,
    String? name,
    double? totalIn,
    double? totalOut,
    double? balance,
  }) {
    return CountPerWarehouse(
      id: id ?? this.id,
      name: name ?? this.name,
      totalIn: totalIn ?? this.totalIn,
      totalOut: totalOut ?? this.totalOut,
      balance: balance ?? this.balance,
    );
  }

  CountPerWarehouse mergeCoef(double unitCoef) {
    return copyWith(balance: balance / unitCoef);
  }
}

class ColorSizePerWarehouse with EquatableMixin {
  final String colorId;
  final String colorName;
  final String sizeId;
  final String sizeName;
  final double totalIn;
  final double totalOut;
  final double balance;

  const ColorSizePerWarehouse({
    required this.colorId,
    required this.colorName,
    required this.sizeId,
    required this.sizeName,
    required this.totalIn,
    required this.totalOut,
    required this.balance,
  });

  const ColorSizePerWarehouse.empty()
    : colorId = '',
      colorName = '',
      sizeId = '',
      sizeName = '',
      totalIn = 0.0,
      totalOut = 0.0,
      balance = 0.0;

  @override
  List<Object?> get props => [
    colorId,
    colorName,
    sizeId,
    sizeName,
    totalIn,
    totalOut,
    balance,
  ];

  ColorSizePerWarehouse copyWith({
    String? colorId,
    String? colorName,
    String? sizeId,
    String? sizeName,
    double? totalIn,
    double? totalOut,
    double? balance,
  }) {
    return ColorSizePerWarehouse(
      colorId: colorId ?? this.colorId,
      colorName: colorName ?? this.colorName,
      sizeId: sizeId ?? this.sizeId,
      sizeName: sizeName ?? this.sizeName,
      totalIn: totalIn ?? this.totalIn,
      totalOut: totalOut ?? this.totalOut,
      balance: balance ?? this.balance,
    );
  }

  ColorSizePerWarehouse mergeCoef(double unitCoef) {
    return copyWith(balance: balance / unitCoef);
  }
}
