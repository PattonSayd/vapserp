import 'package:vaps_erp/core/services/api/helper_models/nullable.dart';

class CountByItem {
  final String id;
  final num count;
  final String name;

  const CountByItem({
    required this.id,
    required this.count,
    required this.name,
  });

  factory CountByItem.fromJson(Map<String, dynamic> json) {
    return CountByItem(
      id: json["id"] as String,
      count: json["count"] as num,
      name: json["name"] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "count": count,
    };
  }

  @override
  String toString() => 'ColorCounter(id: $id, count: $count, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CountByItem &&
        other.id == id &&
        other.count == count &&
        other.name == name;
  }

  static Nullable<List<CountByItem>>? sumItems(
    List<CountByItem>? a,
    List<CountByItem>? b,
  ) {
    if (a == null && b == null) return null;
    if (a == null) return Nullable<List<CountByItem>>(b!);
    if (b == null) return Nullable<List<CountByItem>>(a);

    final map = <String, CountByItem>{
      for (final item in a) item.id: item,
    };

    for (final item in b) {
      final existing = map[item.id];
      if (existing != null) {
        map[item.id] = existing.copyWith(count: existing.count + item.count);
      } else {
        map[item.id] = item;
      }
    }

    return Nullable<List<CountByItem>>(map.values.toList());
  }

  @override
  int get hashCode => id.hashCode ^ count.hashCode ^ name.hashCode;

  CountByItem copyWith({
    String? id,
    num? count,
    String? name,
  }) {
    return CountByItem(
      id: id ?? this.id,
      count: count ?? this.count,
      name: name ?? this.name,
    );
  }
}
