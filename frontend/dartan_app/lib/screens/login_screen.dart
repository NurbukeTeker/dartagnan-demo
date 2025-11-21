import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class LoginScreen extends StatefulWidget {
  final Function(String username) onLoginSuccess;
  final VoidCallback onGoToSignup;

  const LoginScreen({
    required this.onLoginSuccess,
    required this.onGoToSignup,
    super.key,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _controller.forward();
  }

  void login() {
    if (usernameCtrl.text.isNotEmpty && passwordCtrl.text.isNotEmpty) {
      widget.onLoginSuccess(usernameCtrl.text);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter username & password")),
      );
    }
  }

  @override
  void dispose() {
    usernameCtrl.dispose();
    passwordCtrl.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EVATheme.softBg,
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: Container(
            width: 360,
            padding: EdgeInsets.symmetric(vertical: 40, horizontal: 28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12.withOpacity(0.08),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// EVA ICON
                Image.asset(
                  'assets/eva.png',
                  width: 85,
                ),
                SizedBox(height: 16),

                Text(
                  "Welcome Back to EVA",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: EVATheme.textDark,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Log in to continue your journey",
                  style: TextStyle(
                    fontSize: 14,
                    color: EVATheme.textLight,
                  ),
                ),

                SizedBox(height: 28),

                /// USERNAME
                TextField(
                  controller: usernameCtrl,
                  decoration: InputDecoration(
                    labelText: "Username",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: EVATheme.empathLavender, width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 18),

                /// PASSWORD
                TextField(
                  controller: passwordCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: EVATheme.assistantTeal, width: 2),
                    ),
                  ),
                ),

                SizedBox(height: 28),

                /// LOGIN BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: EVATheme.assistantTeal,
                      padding:
                          EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                /// SIGNUP BUTTON
                TextButton(
                  onPressed: widget.onGoToSignup,
                  child: Text(
                    "Don't have an account? Sign up",
                    style: TextStyle(
                      color: EVATheme.empathLavender,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
