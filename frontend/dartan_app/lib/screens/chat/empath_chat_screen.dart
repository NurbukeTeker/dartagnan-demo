import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class EmpathChatScreen extends StatefulWidget {
  final String username;

  const EmpathChatScreen({required this.username, super.key});

  @override
  State<EmpathChatScreen> createState() => _EmpathChatScreenState();
}

class _EmpathChatScreenState extends State<EmpathChatScreen> {
  final List<Map<String, String>> messages = [
    {"from": "eva", "text": "Hi, I'm here. How are you feeling right now?"}
  ];

  final TextEditingController ctrl = TextEditingController();

  void sendMessage() {
    if (ctrl.text.trim().isEmpty) return;

    setState(() {
      messages.add({"from": "user", "text": ctrl.text});
    });

    ctrl.clear();

    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() {
        messages.add({
          "from": "eva",
          "text": "I hear you. Would you like to talk more about it?"
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EVATheme.softBg,
      appBar: AppBar(
        backgroundColor: EVATheme.empathLavender,
        title: Text("EVA — Empath AI"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: messages.map((msg) {
                bool isUser = msg["from"] == "user";

                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isUser
                          ? EVATheme.empathLavender.withOpacity(0.3)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      msg["text"]!,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          /// INPUT BAR
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: ctrl,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.deepPurple),
                  onPressed: sendMessage,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
