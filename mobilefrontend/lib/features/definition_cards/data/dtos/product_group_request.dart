class StockGroupCardsRequest {
  final String? name;
  final String? mainGroupId;
  final String? id;

  const StockGroupCardsRequest._({
    this.name,
    this.mainGroupId,
    this.id,
  });

  const StockGroupCardsRequest.create(String name) : this._(name: name);

  const StockGroupCardsRequest.update(String id, String name)
    : this._(id: id, name: name);

  const StockGroupCardsRequest.linkedToMainGroup({
    required String name,
    required String id,
  }) : this._(name: name, mainGroupId: id);

  @Deprecated('remove it')
  const StockGroupCardsRequest.identified(
    String id,
  ) : this._(id: id);

  Map<String, dynamic> toJson() {
    return {
      if (name != null) 'name': name,
      if (mainGroupId != null) 'mainGroupId': mainGroupId,
    };
  }
}
