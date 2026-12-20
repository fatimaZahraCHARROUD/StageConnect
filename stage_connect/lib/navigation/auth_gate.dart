import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../screens/auth/welcome_screen.dart';
import 'student_shell.dart';
import 'company_shell.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Navigator(
      key: ValueKey(
        auth.isLoggedIn ? 'connected_${auth.currentUser!.id}' : 'disconnected',
      ),
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) {
            if (!auth.isLoggedIn) {
              return const WelcomeScreen();
            }

            if (auth.isEntreprise) {
              return const CompanyShell();
            }

            return const StudentShell();
          },
        );
      },
    );
  }
}
