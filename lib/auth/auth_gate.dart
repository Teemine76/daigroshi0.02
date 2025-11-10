import 'package:flutter/material.dart';
import 'auth_service.dart';
import '../app.dart';
import 'login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: AuthService.instance.authState,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final isLoggedIn = snapshot.data!;

        if (isLoggedIn) {
          return const App();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
