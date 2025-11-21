import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class EVARightPanel extends StatelessWidget {
  final String username;

  const EVARightPanel({required this.username, super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// -------------------------------
          ///  QUICK TIPS
          /// -------------------------------
          Text(
            "Quick Tips",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: EVATheme.textDark,
            ),
          ),
          const SizedBox(height: 12),

          _tipItem(
            text: "Take a mindful break.",
            color: EVATheme.empathLavender,
            icon: Icons.favorite_rounded,
          ),
          _tipItem(
            text: "Nova found 2 new contacts for you.",
            color: EVATheme.mentorGold,
            icon: Icons.lightbulb_rounded,
          ),
          _tipItem(
            text: "Atlas optimized your to-do list.",
            color: EVATheme.assistantTeal,
            icon: Icons.auto_fix_high_rounded,
          ),

          const SizedBox(height: 30),

          /// -------------------------------
          ///  MOOD SNAPSHOT
          /// -------------------------------
          Text(
            "Mood Snapshot",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: EVATheme.textDark,
            ),
          ),
          const SizedBox(height: 12),

          _statusCard(
            title: "Current Mood",
            value: "Balanced",
            color: EVATheme.empathLavender,
            icon: Icons.self_improvement_rounded,
          ),

          const SizedBox(height: 20),

          /// -------------------------------
          ///  CAREER INSIGHT
          /// -------------------------------
          Text(
            "Career Progress (Nova)",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: EVATheme.textDark,
            ),
          ),
          const SizedBox(height: 12),

          _statusCard(
            title: "Profile Strength",
            value: "78%",
            color: EVATheme.mentorGold,
            icon: Icons.auto_graph_rounded,
          ),

          const SizedBox(height: 30),

          /// -------------------------------
          ///  MEMORY VAULT
          /// -------------------------------
          Text(
            "Memory Vault",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: EVATheme.textDark,
            ),
          ),
          const SizedBox(height: 12),

          _tipItem(
            text: "You added a new memory entry.",
            color: EVATheme.empathLavender,
            icon: Icons.bookmark_rounded,
          ),
        ],
      ),
    );
  }

  /// ============================================================
  /// TIP ITEM
  /// ============================================================
  Widget _tipItem({
    required String text,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: EVATheme.textLight,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ============================================================
  /// STATUS CARD
  /// ============================================================
  Widget _statusCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border(left: BorderSide(color: color, width: 6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 16),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: EVATheme.textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),

              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
