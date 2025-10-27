class AuthResponse {
  final String authToken;
  final String refreshToken;

  AuthResponse({required this.authToken, required this.refreshToken});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      authToken: json['authToken'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'authToken': authToken, 'refreshToken': refreshToken};
  }
}
