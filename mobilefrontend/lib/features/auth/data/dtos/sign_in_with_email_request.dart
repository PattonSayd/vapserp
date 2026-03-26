class SignInWithEmailRequest {
  final String tenantPrefix;
  final String username;
  final String password;

  const SignInWithEmailRequest({
    required this.tenantPrefix,
    required this.username,
    required this.password,
  });

  factory SignInWithEmailRequest.trim(String username, String password) {
    return SignInWithEmailRequest(
      tenantPrefix: 'hetzner',
      username: username.trim(),
      password: password.trim(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tenantPrefix': tenantPrefix,
      'username': username,
      'password': password,
    };
  }
}
