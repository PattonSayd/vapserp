import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/currencies/data/dtos/currency_dto.dart';
import 'package:vaps_erp/features/documents/customer/data/business_type.dart';
import 'package:vaps_erp/features/documents/customer/data/party_type.dart';
import 'package:vaps_erp/features/documents/customer/domain/customer.dart';
import 'package:vaps_erp/features/taxes/data/tax_dto.dart';

class CustomerDto extends EntityConverter<Customer> {
  final String id;
  final String code;
  final String name;
  final String? tin;
  final int partyType;
  final int businessType;
  final CurrencyDto currency;
  final bool chainOfStores;
  final NameRefDto? representative;
  final NameRefDto? mainGroup;
  final NameRefDto? subGroup;
  final NameRefDto? region;
  final NameRefDto? priceType;
  final TaxDto? omvTaxType;

  const CustomerDto({
    required this.id,
    required this.code,
    required this.name,
    this.tin,
    required this.partyType,
    required this.businessType,
    required this.currency,
    required this.chainOfStores,
    this.representative,
    this.mainGroup,
    this.subGroup,
    this.region,
    this.priceType,
    this.omvTaxType,
  });

  factory CustomerDto.fromJson(Map<String, dynamic> json) => CustomerDto(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    tin: json['tin'] as String?,
    partyType: json['partyType'] as int,
    businessType: json['businessType'] as int,
    currency: CurrencyDto.fromJson(json['currency']),
    chainOfStores: json['chainOfStores'] as bool,
    representative: json['representative'] != null
        ? NameRefDto.fromJson(json['representative'])
        : null,
    mainGroup: json['mainGroup'] != null
        ? NameRefDto.fromJson(json['mainGroup'])
        : null,
    subGroup: json['subGroup'] != null
        ? NameRefDto.fromJson(json['subGroup'])
        : null,
    region: json['region'] != null ? NameRefDto.fromJson(json['region']) : null,
    priceType: json['priceType'] != null
        ? NameRefDto.fromJson(json['priceType'])
        : null,
    omvTaxType: json['omvTaxType'] != null
        ? TaxDto.fromJson(json['omvTaxType'])
        : null,
  );

  @override
  Customer get toEntity => Customer(
    id: id,
    code: code,
    name: name,
    tin: tin,
    partyType: PartyType.fromCode(partyType),
    businessType: BusinessType.fromCode(businessType),
    currency: currency.toEntity,
    chainOfStores: chainOfStores,
    representative: representative?.toEntity,
    mainGroup: mainGroup?.toEntity,
    subGroup: subGroup?.toEntity,
    region: region?.toEntity,
    priceType: priceType?.toEntity,
  );
}
