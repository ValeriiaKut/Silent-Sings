typedef LoginCallback = Future<String?> Function(String email, String password);

typedef RegistrationCallback = Future<String?> Function(
  String name,
  String email,
  String password,
);
