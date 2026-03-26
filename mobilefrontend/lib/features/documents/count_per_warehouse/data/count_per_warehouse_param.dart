class CountPerWarehouseParam {
  final String stockId;
  final String warehouseId;

  const CountPerWarehouseParam({
    required this.stockId,
    required this.warehouseId,
  });

  Map<String, dynamic> toJson() {
    return {
      'stockId': stockId,
      'warehouseId': warehouseId,
    };
  }
}
