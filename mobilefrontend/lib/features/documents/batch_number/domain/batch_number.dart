import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';

class BatchNumber {
  final String id;
  final String code;
  final NameRef product;
  final String manufacturerDate;
  final String expireDate;
  final String description;
  final double grossWeight;
  final double netWeight;
  final double? width;
  final double? length;
  final double? height;
  final double? gravity;
  final String? customCode1;
  final String? customCode2;
  final String? customCode3;
  final String? customCode4;
  final String? customCode5;
  final String? customCode6;
  final String? customCode7;
  final String? customCode8;
  final String? customCode9;
  final String? customCode10;

  const BatchNumber({
    required this.id,
    required this.code,
    required this.product,
    required this.manufacturerDate,
    required this.expireDate,
    required this.description,
    required this.grossWeight,
    required this.netWeight,
    this.width,
    this.length,
    this.height,
    this.gravity,
    this.customCode1,
    this.customCode2,
    this.customCode3,
    this.customCode4,
    this.customCode5,
    this.customCode6,
    this.customCode7,
    this.customCode8,
    this.customCode9,
    this.customCode10,
  });

  @override
  String toString() {
    return 'BatchNumber(id: $id, code: $code, product: $product, manufacturerDate: $manufacturerDate, expireDate: $expireDate, description: $description, grossWeight: $grossWeight, netWeight: $netWeight, width: $width, length: $length, height: $height, gravity: $gravity, customCode1: $customCode1, customCode2: $customCode2, customCode3: $customCode3, customCode4: $customCode4, customCode5: $customCode5, customCode6: $customCode6, customCode7: $customCode7, customCode8: $customCode8, customCode9: $customCode9, customCode10: $customCode10)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is BatchNumber &&
        other.id == id &&
        other.code == code &&
        other.product == product &&
        other.manufacturerDate == manufacturerDate &&
        other.expireDate == expireDate &&
        other.description == description &&
        other.grossWeight == grossWeight &&
        other.netWeight == netWeight &&
        other.width == width &&
        other.length == length &&
        other.height == height &&
        other.gravity == gravity &&
        other.customCode1 == customCode1 &&
        other.customCode2 == customCode2 &&
        other.customCode3 == customCode3 &&
        other.customCode4 == customCode4 &&
        other.customCode5 == customCode5 &&
        other.customCode6 == customCode6 &&
        other.customCode7 == customCode7 &&
        other.customCode8 == customCode8 &&
        other.customCode9 == customCode9 &&
        other.customCode10 == customCode10;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        code.hashCode ^
        product.hashCode ^
        manufacturerDate.hashCode ^
        expireDate.hashCode ^
        description.hashCode ^
        grossWeight.hashCode ^
        netWeight.hashCode ^
        width.hashCode ^
        length.hashCode ^
        height.hashCode ^
        gravity.hashCode ^
        customCode1.hashCode ^
        customCode2.hashCode ^
        customCode3.hashCode ^
        customCode4.hashCode ^
        customCode5.hashCode ^
        customCode6.hashCode ^
        customCode7.hashCode ^
        customCode8.hashCode ^
        customCode9.hashCode ^
        customCode10.hashCode;
  }
}
