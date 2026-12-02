import 'package:flutter/material.dart';
import 'package:handle_hero/ui/auth/auth_callbacks.dart';
import 'package:handle_hero/ui/auth/auth_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({
    super.key,
    required this.onLogin,
    required this.onOpenRegistration,
  });

  final LoginCallback onLogin;
  final VoidCallback onOpenRegistration;

  @override
  Widget build(BuildContext context) => AuthForm(
    isRegistration: false,
    onSubmit: (name, email, password) => onLogin(email, password),
    onOpenOtherScreen: onOpenRegistration,
  );
}
