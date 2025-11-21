import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class MentorChatScreen extends StatefulWidget {
  final String username;

  const MentorChatScreen({required this.username, super.key});

  @override
  State<MentorChatScreen> createState() => _MentorChatScreenState();
}

class _MentorChatScreenState extends State<MentorChatScreen> {
  final List<Map<String, String>> messages = [
    {"from": "nova", "text": "Hello! What career goal are you exploring today?"}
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
          "from": "nova",
          "text": "That's interesting! Want a personalized roadmap?"
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EVATheme.softBg,
      appBar: AppBar(
        backgroundColor: EVATheme.mentorGold,
        title: Text("Nova — Mentor AI"),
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
                          ? EVATheme.mentorGold.withOpacity(0.3)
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

          /// INPUT
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: ctrl,
                    decoration: const InputDecoration(
                      hintText: "Ask Nova something...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.orange),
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
