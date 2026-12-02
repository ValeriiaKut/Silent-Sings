import 'package:flutter/material.dart';
import 'package:handle_hero/ui/auth/auth_callbacks.dart';
import 'package:handle_hero/ui/auth/auth_form.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({
    super.key,
    required this.onRegister,
  });

  final RegistrationCallback onRegister;

  @override
  Widget build(BuildContext context) => AuthForm(
    isRegistration: true,
    onSubmit: onRegister,
    onOpenOtherScreen: () => Navigator.pop(context),
  );
}
