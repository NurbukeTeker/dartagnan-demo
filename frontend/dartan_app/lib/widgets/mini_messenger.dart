import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class MiniMessenger extends StatefulWidget {
  final String username;

  const MiniMessenger({
    super.key,
    required this.username,
  });

  @override
  State<MiniMessenger> createState() => _MiniMessengerState();
}

class _MiniMessengerState extends State<MiniMessenger> {
  bool isOpen = false;

  final List<Map<String, String>> miniMessages = [
    {
      "role": "ai",
      "msg": "Hi! I’m EVA. What do you need help with, just quickly?"
    }
  ];

  final TextEditingController controller = TextEditingController();
  final ScrollController scrollCtrl = ScrollController();

  void _scrollToEnd() {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (scrollCtrl.hasClients) {
        scrollCtrl.animateTo(
          scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void sendQuickMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      miniMessages.add({"role": "user", "msg": text});
      controller.clear();
    });

    _scrollToEnd();

    Future.delayed(const Duration(milliseconds: 350), () {
      setState(() {
        miniMessages.add({
          "role": "ai",
          "msg":
              "Got it ${widget.username.split(' ').first}! Let me handle that 😊"
        });
      });
      _scrollToEnd();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ---------------------------------------------------------
        // CHAT BUTTON (Floating Action Button)
        // ---------------------------------------------------------
        Positioned(
          bottom: 22,
          right: 22,
          child: FloatingActionButton(
            backgroundColor: EVATheme.assistantTeal,
            elevation: 4,
            onPressed: () => setState(() => isOpen = !isOpen),
            child: Icon(
              isOpen ? Icons.close : Icons.chat_bubble_rounded,
              color: Colors.white,
            ),
          ),
        ),

        // ---------------------------------------------------------
        // POPUP CHAT WINDOW
        // ---------------------------------------------------------
        if (isOpen)
          Positioned(
            bottom: 90,
            right: 22,
            child: AnimatedScale(
              scale: isOpen ? 1 : 0.85,
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutBack,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 240),
                opacity: isOpen ? 1 : 0,
                child: Material(
                  elevation: 14,
                  borderRadius: BorderRadius.circular(16),
                  clipBehavior: Clip.antiAlias,
                  child: Container(
                    width: 300,
                    height: 420,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        // ---------------------------------------------------
                        // HEADER
                        // ---------------------------------------------------
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor:
                                  EVATheme.empathLavender.withOpacity(0.18),
                              child: Icon(Icons.bolt_rounded,
                                  color: EVATheme.empathLavender),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              "Quick Chat — EVA",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            Icon(Icons.more_horiz,
                                size: 20, color: EVATheme.textLight),
                          ],
                        ),

                        const Divider(height: 22),

                        // ---------------------------------------------------
                        // MESSAGES LIST
                        // ---------------------------------------------------
                        Expanded(
                          child: ListView.builder(
                            controller: scrollCtrl,
                            itemCount: miniMessages.length,
                            padding: const EdgeInsets.only(bottom: 8),
                            itemBuilder: (context, index) {
                              final msg = miniMessages[index];
                              final bool isUser = msg["role"] == "user";

                              return Align(
                                alignment: isUser
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 9),
                                  decoration: BoxDecoration(
                                    color: isUser
                                        ? Colors.grey.shade200
                                        : EVATheme.empathLavender
                                            .withOpacity(0.20),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    msg["msg"]!,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 6),

                        // ---------------------------------------------------
                        // INPUT AREA
                        // ---------------------------------------------------
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller,
                                decoration: InputDecoration(
                                  hintText: "Type something…",
                                  contentPadding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onSubmitted: (_) => sendQuickMessage(),
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: Icon(Icons.send_rounded,
                                  color: EVATheme.assistantTeal, size: 26),
                              onPressed: sendQuickMessage,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
