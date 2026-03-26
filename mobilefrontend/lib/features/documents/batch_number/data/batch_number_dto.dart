import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/documents/batch_number/domain/batch_number.dart';

class BatchNumberDto extends EntityConverter<BatchNumber> {
  final String id;
  final String code;
  final NameRefDto product;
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

  const BatchNumberDto({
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

  factory BatchNumberDto.fromJson(Map<String, dynamic> json) {
    return BatchNumberDto(
      id: json['id'] as String,
      code: json['code'] as String,
      product: NameRefDto.fromJson(json['product'] as Map<String, dynamic>),
      manufacturerDate: json['manufacturerDate'] as String,
      expireDate: json['expireDate'] as String,
      description: json['description'] as String,
      grossWeight: (json['grossWeight'] as num).toDouble(),
      netWeight: (json['netWeight'] as num).toDouble(),
      width: (json['width'] as num?)?.toDouble(),
      length: (json['length'] as num?)?.toDouble(),
      height: (json['height'] as num?)?.toDouble(),
      gravity: (json['gravity'] as num?)?.toDouble(),
      customCode1: json['customCode1'] as String?,
      customCode2: json['customCode2'] as String?,
      customCode3: json['customCode3'] as String?,
      customCode4: json['customCode4'] as String?,
      customCode5: json['customCode5'] as String?,
      customCode6: json['customCode6'] as String?,
      customCode7: json['customCode7'] as String?,
      customCode8: json['customCode8'] as String?,
      customCode9: json['customCode9'] as String?,
      customCode10: json['customCode10'] as String?,
    );
  }

  @override
  BatchNumber get toEntity => BatchNumber(
    id: id,
    code: code,
    product: product.toEntity,
    manufacturerDate: manufacturerDate,
    expireDate: expireDate,
    description: description,
    grossWeight: grossWeight,
    netWeight: netWeight,
    width: width,
    length: length,
    height: height,
    gravity: gravity,
    customCode1: customCode1,
    customCode2: customCode2,
    customCode3: customCode3,
    customCode4: customCode4,
    customCode5: customCode5,
    customCode6: customCode6,
    customCode7: customCode7,
    customCode8: customCode8,
    customCode9: customCode9,
    customCode10: customCode10,
  );
}
