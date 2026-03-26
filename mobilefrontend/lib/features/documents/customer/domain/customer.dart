import 'package:equatable/equatable.dart';
import 'package:vaps_erp/core/services/api/helper_models/field_option.dart';
import 'package:vaps_erp/features/currencies/doimain/currency.dart';
import 'package:vaps_erp/features/documents/customer/data/business_type.dart';
import 'package:vaps_erp/features/documents/customer/data/party_type.dart';
import 'package:vaps_erp/features/taxes/domain/tax.dart';

class Customer with EquatableMixin {
  final String id;
  final String code;
  final String name;
  final String? tin;
  final PartyType partyType;
  final BusinessType businessType;
  final Currency currency;
  final bool chainOfStores;
  final NameRef? representative;
  final NameRef? mainGroup;
  final NameRef? subGroup;
  final NameRef? region;
  final NameRef? priceType;
  final TaxBo? omvTaxType;

  const Customer({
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

  @override
  List<Object?> get props => [
    id,
    code,
    name,
    tin,
    partyType,
    businessType,
    currency,
    chainOfStores,
    representative,
    mainGroup,
    subGroup,
    region,
    priceType,
    omvTaxType,
  ];
}
