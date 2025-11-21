import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class AssistantChatScreen extends StatefulWidget {
  final String username;

  const AssistantChatScreen({required this.username, super.key});

  @override
  State<AssistantChatScreen> createState() => _AssistantChatScreenState();
}

class _AssistantChatScreenState extends State<AssistantChatScreen> {
  final List<Map<String, String>> messages = [
    {"from": "atlas", "text": "Hi! What task can I help you with today?"}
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
          "from": "atlas",
          "text": "Done! Need help with anything else?"
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EVATheme.softBg,
      appBar: AppBar(
        backgroundColor: EVATheme.assistantTeal,
        title: Text("Atlas — Assistant AI"),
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
                          ? EVATheme.assistantTeal.withOpacity(0.3)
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
                      hintText: "Ask Atlas anything...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon:
                      const Icon(Icons.send, color: Color.fromARGB(255, 0, 134, 134)),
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
