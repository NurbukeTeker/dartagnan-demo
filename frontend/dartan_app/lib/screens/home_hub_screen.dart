import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../layout/eva_navbar.dart';
import '../screens/chat/empath_chat_screen.dart';
import '../screens/chat/mentor_chat_screen.dart';
import '../screens/chat/assistant_chat_screen.dart';

class HomeHubScreen extends StatelessWidget {
  final String username;
  const HomeHubScreen({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EVATheme.softBg,

      // 🔥 TOP NAVBAR ALWAYS VISIBLE
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: EVANavBar(username: username),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Choose Your Mode",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text(
              "Hi $username, how would you like to continue?",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 32),

            /// EVA – EMPATH
            _modeOption(
              context,
              title: "EVA — Empath",
              subtitle: "Emotional AI Companion",
              color: EVATheme.empathLavender,
              icon: Icons.favorite,
              screen: EmpathChatScreen(username: username),
            ),

            SizedBox(height: 20),

            /// NOVA – MENTOR
            _modeOption(
              context,
              title: "Nova — Mentor",
              subtitle: "Career Growth & Insights",
              color: EVATheme.mentorGold,
              icon: Icons.lightbulb,
              screen: MentorChatScreen(username: username),
            ),

            SizedBox(height: 20),

            /// ATLAS – ASSISTANT
            _modeOption(
              context,
              title: "Atlas — Assistant",
              subtitle: "Daily Tasks & Productivity",
              color: EVATheme.assistantTeal,
              icon: Icons.auto_fix_high,
              screen: AssistantChatScreen(username: username),
            ),
          ],
        ),
      ),
    );
  }

  Widget _modeOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
    required Widget screen,
  }) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border(left: BorderSide(color: color, width: 6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.08),
              blurRadius: 12,
              offset: Offset(0, 6),
            )
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color, size: 28),
            ),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(fontSize: 14, color: Colors.black54)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
