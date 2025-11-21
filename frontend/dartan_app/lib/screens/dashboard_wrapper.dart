import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import 'dashboard_web.dart';
import 'dashboard_mobile.dart';

class DashboardWrapper extends StatelessWidget {
  final String username;

  const DashboardWrapper({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 700;

    return isMobile
        ? DashboardMobile(username: username)
        : DashboardWeb(username: username);
  }
}
