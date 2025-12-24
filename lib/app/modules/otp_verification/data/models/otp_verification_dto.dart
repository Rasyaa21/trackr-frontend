class OtpVerificationDto {
  final String accessToken;
  final String email;
  final String message;

  OtpVerificationDto({
    required this.accessToken,
    required this.email,
    required this.message,
  });

  factory OtpVerificationDto.fromJson(Map<String, dynamic> json) {
    return OtpVerificationDto(
      accessToken: json['access_token'],
      email: json['email'],
      message: json['message'],
    );
  }
}
