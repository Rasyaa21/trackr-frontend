class UserDto {
  final String id;
  final String name;
  final String email;
  final bool isEmailVerified;
  final String createdAt;
  final String updatedAt;

  UserDto({
    required this.id,
    required this.name,
    required this.email,
    required this.isEmailVerified,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      isEmailVerified: json['is_email_verified'] ?? false,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
