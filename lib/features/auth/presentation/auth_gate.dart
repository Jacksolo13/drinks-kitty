import 'package:drinks_kitty/features/auth/data/auth_repository.dart';
import 'package:drinks_kitty/features/auth/presentation/login_screen.dart';
import 'package:drinks_kitty/features/groups/presentation/home_shell.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthRepository>();
    return auth.isSignedIn ? const HomeShell() : const LoginScreen();
  }
}
