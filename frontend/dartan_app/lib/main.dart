import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';

void main() {
  runApp(const DartanApp());
}

class DartanApp extends StatelessWidget {
  const DartanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'D’Artagnan AI Demo',
      debugShowCheckedModeBanner: false,
      home: const ChatScreen(),
    );
  }
}
