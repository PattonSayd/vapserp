class UnitRequest {
  final String code;
  final int unitType;

  const UnitRequest({
    required this.code,
    required this.unitType,
  });

  factory UnitRequest.fromJson(Map<String, dynamic> json) {
    return UnitRequest(
      code: json['code'] as String,
      unitType: json['unitType'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'unitType': unitType,
    };
  }
}
