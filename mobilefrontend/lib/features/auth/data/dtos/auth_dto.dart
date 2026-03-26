import 'package:vaps_erp/core/services/api/helper_models/entity_converter.dart';
import 'package:vaps_erp/features/auth/domain/user.dart';

class UserDto extends EntityConverter<User> {
  final String token;
  final String userId;
  final String username;
  final String tenantName;

  const UserDto({
    required this.token,
    required this.userId,
    required this.username,
    required this.tenantName,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      token: json['token'] as String,
      userId: json['userId'] as String,
      username: json['username'] as String,
      tenantName: json['tenantName'] as String,
    );
  }

  @override
  User get toEntity => User(
    token: token,
    userId: userId,
    username: username,
    tenantName: tenantName,
  );

  factory UserDto.fromEntity(User entity) {
    return UserDto(
      token: entity.token,
      userId: entity.userId,
      username: entity.username,
      tenantName: entity.tenantName,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'userId': userId,
      'username': username,
      'tenantName': tenantName,
    };
  }
}





// {
//     "token": "eyJhbGciOiJIUzI1NiJ9.eyJST0xFXyI6IkRFUE8iLCJyb2xlSWQiOiI2Y2NlZmUyOC0xMTRjLTQ1Y2MtOTBmYy1lMzEyMWM2YjcxZTciLCJ1c2VySWQiOiIzY2ZmMzNmOC1hMjA1LTRlMzctYjY0NC1jMjM4MjEzNTQ1ZjgiLCJzdWIiOiJkZXBvQGhldHpuZXIiLCJpYXQiOjE3NTkxMjk4MDAsImV4cCI6MTc1OTQ4OTgwMH0.GZs4LDmYp-2iWkFwwil-TJfIVF5eGRU70CJhpqnhVKY",
//     "userId": "3cff33f8-a205-4e37-b644-c238213545f8",
//     "username": "depo",
//     "tenantName": "hetzner"
//   }