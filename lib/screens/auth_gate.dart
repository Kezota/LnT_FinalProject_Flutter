import 'package:flutter/material.dart';

import 'package:lnt_finalproject_flutter/models/app_user.dart';
import 'package:lnt_finalproject_flutter/screens/home_page.dart';
import 'package:lnt_finalproject_flutter/screens/login_page.dart';
import 'package:lnt_finalproject_flutter/services/auth_storage.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: AuthStorage.currentUserEmail(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final email = snapshot.data;
        if (email == null) {
          return const LoginPage();
        }

        return FutureBuilder<AppUser?>(
          future: AuthStorage.findUserByEmail(email),
          builder: (context, userSnapshot) {
            if (userSnapshot.connectionState != ConnectionState.done) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            final user = userSnapshot.data;
            if (user == null) {
              return const LoginPage();
            }

            return HomePage(user: user);
          },
        );
      },
    );
  }
}
