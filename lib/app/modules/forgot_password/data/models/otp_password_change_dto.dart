class OtpPasswordChangeDto {
  final String verifyToken;

  OtpPasswordChangeDto({required this.verifyToken});

  factory OtpPasswordChangeDto.fromJson(Map<String, dynamic> json) {
    return OtpPasswordChangeDto(verifyToken: json['verification_token'] ?? '');
  }
}
