import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'dashboard_wrapper.dart';

class AuthGate extends StatefulWidget {
  @override
  _AuthGateState createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool isLoggedIn = false;
  String? username;

  @override
  Widget build(BuildContext context) {
    // LOGIN BAŞARILIYSA → DASHBOARD'A GİT
    if (isLoggedIn && username != null) {
      return DashboardWrapper(username: username!);
    }

    // LOGIN SCREEN
    return LoginScreen(
      onLoginSuccess: (user) {
        setState(() {
          isLoggedIn = true;
          username = user;
        });
      },
      onGoToSignup: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SignupScreen(
              onSignupSuccess: (user) {
                setState(() {
                  isLoggedIn = true;
                  username = user;
                });
              },
            ),
          ),
        );
      },
    );
  }
}
