import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(DartanianApp());
}

class DartanianApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat D\'Artagnan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: SplashScreen(),
    );
  }
}
