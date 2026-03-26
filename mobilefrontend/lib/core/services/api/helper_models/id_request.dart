class IdRequest {
  final String id;

  const IdRequest({required this.id});

  Map<String, dynamic> toJson() {
    return {
      'id': id,
    };
  }

  @override
  String toString() => 'IdRequest(id: $id)';
}
