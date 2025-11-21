import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../screens/chat/empath_chat_screen.dart';
import '../screens/chat/mentor_chat_screen.dart';
import '../screens/chat/assistant_chat_screen.dart';
import '../screens/home_hub_screen.dart';

class EVASidebar extends StatelessWidget {
  final String username;

  const EVASidebar({required this.username, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(18),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            /// --------------------------------
            /// PROFILE SECTION
            /// --------------------------------
            CircleAvatar(
              radius: 38,
              backgroundColor: EVATheme.empathLavender.withOpacity(0.3),
              child: const Icon(
                Icons.person,
                size: 42,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            Text(
              username,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              "EVA Member",
              style: TextStyle(
                color: EVATheme.textLight,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 16),
            const Divider(),

            /// --------------------------------
            /// MODE SWITCHER
            /// --------------------------------
            const SizedBox(height: 10),
            const Text(
              "Modes",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            _modeButton(
              context,
              label: "EVA (Empath)",
              color: EVATheme.empathLavender,
              icon: Icons.favorite_rounded,
              screen: EmpathChatScreen(username: username),
            ),

            _modeButton(
              context,
              label: "Nova (Mentor)",
              color: EVATheme.mentorGold,
              icon: Icons.lightbulb_rounded,
              screen: MentorChatScreen(username: username),
            ),

            _modeButton(
              context,
              label: "Atlas (Assistant)",
              color: EVATheme.assistantTeal,
              icon: Icons.auto_fix_high_rounded,
              screen: AssistantChatScreen(username: username),
            ),

            const SizedBox(height: 20),
            const Divider(),

            /// HOME HUB (FULL MODE SELECTOR)
            const SizedBox(height: 10),
            _homeHubButton(context),
          ],
        ),
      ),
    );
  }

  /// ===========================================================
  /// MODE BUTTON WIDGET
  /// ===========================================================
  Widget _modeButton(
    BuildContext context, {
    required String label,
    required Color color,
    required IconData icon,
    required Widget screen,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: color.withOpacity(0.25),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }

  /// ===========================================================
  /// HOME HUB BUTTON
  /// ===========================================================
  Widget _homeHubButton(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => HomeHubScreen(username: username),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(Icons.grid_view_rounded,
                color: EVATheme.textDark, size: 20),
            const SizedBox(width: 12),
            const Text(
              "All Modes",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
