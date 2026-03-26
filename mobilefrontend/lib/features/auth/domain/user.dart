class User {
  final String token;
  final String userId;
  final String username;
  final String tenantName;

  const User({
    required this.token,
    required this.userId,
    required this.username,
    required this.tenantName,
  });

  @override
  String toString() {
    return 'User(token: ${_shortToken()}, userId: $userId, username: $username, tenantName: $tenantName)';
  }

  /// Короткая версия токена для логов
  String _shortToken({int visible = 8}) {
    if (token.length <= visible * 2) return token;
    return '${token.substring(0, visible)}...${token.substring(token.length - visible)}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User &&
        other.token == token &&
        other.userId == userId &&
        other.username == username &&
        other.tenantName == tenantName;
  }

  @override
  int get hashCode {
    return token.hashCode ^
        userId.hashCode ^
        username.hashCode ^
        tenantName.hashCode;
  }
}
