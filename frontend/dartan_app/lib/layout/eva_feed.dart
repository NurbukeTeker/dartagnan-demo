import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class EVAFeed extends StatelessWidget {
  final String username;

  const EVAFeed({required this.username, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _feedCard(
          title: "Daily Check-In",
          icon: Icons.favorite_rounded,
          content: "How are you feeling today, $username?",
          color: EVATheme.empathLavender,
        ),
        const SizedBox(height: 18),
        _feedCard(
          title: "Career Insight",
          icon: Icons.lightbulb_rounded,
          content:
              "Nova recommends updating your AI portfolio to increase recruiter engagement.",
          color: EVATheme.mentorGold,
        ),
        const SizedBox(height: 18),
        _feedCard(
          title: "Productivity Boost",
          icon: Icons.auto_fix_high_rounded,
          content:
              "Atlas organized your tasks for today. You're all set!",
          color: EVATheme.assistantTeal,
        ),
      ],
    );
  }

  Widget _feedCard({
    required String title,
    required String content,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: color, width: 6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Text(
            content,
            style: TextStyle(fontSize: 15, color: EVATheme.textDark),
          ),

          const SizedBox(height: 16),

          Text(
            "Just now",
            style: TextStyle(
              fontSize: 12,
              color: Colors.black45,
            ),
          )
        ],
      ),
    );
  }
}
