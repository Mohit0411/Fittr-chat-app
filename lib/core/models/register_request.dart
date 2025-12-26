class RegisterRequest {
  final String email;
  final String password;
  final String username;
  final String? displayName;

  RegisterRequest({
    required this.email,
    required this.password,
    required this.username,
    this.displayName,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'username': username,
      if (displayName != null) 'displayName': displayName,
    };
  }
}
