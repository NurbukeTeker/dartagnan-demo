import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../layout/eva_navbar.dart';
import '../layout/eva_sidebar.dart';
import '../layout/eva_feed.dart';
import '../layout/eva_right_panel.dart';
import '../widgets/mini_messenger.dart';

class DashboardScreen extends StatelessWidget {
  final String username;

  const DashboardScreen({
    super.key,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: EVATheme.softBg,

          // ------------------------------------------------------------------
          // TOP NAVBAR
          // ------------------------------------------------------------------
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: EVANavBar(username: username),
          ),

          // ------------------------------------------------------------------
          // MOBILE DRAWER (Sidebar)
          // ------------------------------------------------------------------
          drawer: isMobile
              ? Drawer(
                  child: EVASidebar(username: username),
                )
              : null,

          // ------------------------------------------------------------------
          // MAIN LAYOUT
          // ------------------------------------------------------------------
          body: Row(
            children: [
              // ----------------------------------------------------------
              // LEFT SIDEBAR (only desktop)
              // ----------------------------------------------------------
              if (!isMobile)
                SizedBox(
                  width: 240,
                  child: EVASidebar(username: username),
                ),

              // ----------------------------------------------------------
              // CENTER FEED
              // ----------------------------------------------------------
              Expanded(
                flex: 3,
                child: EVAFeed(username: username),
              ),

              // ----------------------------------------------------------
              // RIGHT PANEL (desktop only)
              // ----------------------------------------------------------
              if (!isMobile)
                SizedBox(
                  width: 260,
                  child: EVARightPanel(username: username),
                ),
            ],
          ),
        ),

        // ------------------------------------------------------------------
        // FLOATING MINI MESSENGER OVERLAY
        // ------------------------------------------------------------------
        MiniMessenger(username: username),
      ],
    );
  }
}
