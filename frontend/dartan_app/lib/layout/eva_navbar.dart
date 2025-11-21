import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../screens/home_hub_screen.dart';
import '../screens/dashboard_screen.dart';

class EVANavBar extends StatelessWidget {
  final String username;

  const EVANavBar({required this.username, super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      titleSpacing: 20,
      automaticallyImplyLeading: false,

      title: Row(
        children: [
          Image.asset(
            'assets/eva.png', // main EVA icon
            width: 32,
            height: 32,
          ),
          const SizedBox(width: 12),
          Text(
            "EVA Platform",
            style: TextStyle(
              color: EVATheme.textDark,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ],
      ),

      actions: [
        _navItem(
          label: "Home",
          icon: Icons.home_filled,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => DashboardScreen(username: username)),
          ),
        ),

        _navItem(
          label: "Modes",
          icon: Icons.apps,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => HomeHubScreen(username: username)),
          ),
        ),

        _navItem(
          label: "Network",
          icon: Icons.people_alt_outlined,
          onTap: () {},
        ),

        _navItem(
          label: "Share",
          icon: Icons.add_box_outlined,
          onTap: () {},
        ),

        _navItem(
          label: "Notifications",
          icon: Icons.notifications_outlined,
          onTap: () {},
        ),

        const SizedBox(width: 18),

        /// USER PROFILE AVATAR
        Row(
          children: [
            CircleAvatar(
              radius: 17,
              backgroundColor: EVATheme.empathLavender.withOpacity(0.2),
              child: const Icon(Icons.person, color: Colors.black87),
            ),
            const SizedBox(width: 8),
            Text(
              username,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 20),
          ],
        ),
      ],
    );
  }

  Widget _navItem({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, size: 20, color: EVATheme.textDark),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: EVATheme.textDark,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
