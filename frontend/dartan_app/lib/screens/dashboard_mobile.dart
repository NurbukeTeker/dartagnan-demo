import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../layout/eva_feed.dart';
import '../screens/home_hub_screen.dart';
import '../screens/chat/assistant_chat_screen.dart';
import '../widgets/mini_messenger.dart';

class DashboardMobile extends StatefulWidget {
  final String username;

  const DashboardMobile({
    super.key,
    required this.username,
  });

  @override
  State<DashboardMobile> createState() => _DashboardMobileState();
}

class _DashboardMobileState extends State<DashboardMobile> {
  int index = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [
      EVAFeed(username: widget.username),
      HomeHubScreen(username: widget.username),
      Placeholder(),   // Network → later
      Placeholder(),   // Share → later
      Placeholder(),   // Notifications → later
      AssistantChatScreen(username: widget.username),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EVATheme.softBg,

      appBar: AppBar(
        title: Text(
          "Hello, ${widget.username}",
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),

      body: pages[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: EVATheme.assistantTeal,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: "Modes"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Network"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: "Share"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Alerts"),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "EVA"),
        ],
      ),

      floatingActionButton: MiniMessenger(username: widget.username),
    );
  }
}
