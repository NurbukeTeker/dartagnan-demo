import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../layout/eva_navbar.dart';
import '../layout/eva_sidebar.dart';
import '../layout/eva_feed.dart';
import '../layout/eva_right_panel.dart';
import '../widgets/mini_messenger.dart';

class DashboardWeb extends StatelessWidget {
  final String username;

  const DashboardWeb({
    super.key,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: EVATheme.softBg,

          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: EVANavBar(username: username),
          ),

          body: Row(
            children: [
              SizedBox(
                width: 240,
                child: EVASidebar(username: username),
              ),

              Expanded(
                child: EVAFeed(username: username),
              ),

              SizedBox(
                width: 260,
                child: EVARightPanel(username: username),
              ),
            ],
          ),
        ),

        MiniMessenger(username: username),
      ],
    );
  }
}
