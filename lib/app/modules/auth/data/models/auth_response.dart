import 'user_dto.dart';

class AuthResponse {
  final UserDto user;
  final String token;

  AuthResponse({required this.user, required this.token});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: UserDto.fromJson(json['user']),
      token: json['token'],
    );
  }
}
