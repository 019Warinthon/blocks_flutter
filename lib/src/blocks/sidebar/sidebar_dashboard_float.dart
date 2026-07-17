import 'package:flutter/material.dart';
import 'sidebar_dashboard_inset.dart';

/// Sidebar - 03: Dashboard Floating
///
/// A premium floating sidebar wrapped in margin padding, featuring elevated card shadows,
/// border radius borders, and collapsible routes sub-menus.
///
/// Web source: blocks.so/sidebar-03
class SidebarDashboardFloat extends StatelessWidget {
  const SidebarDashboardFloat({super.key});

  @override
  Widget build(BuildContext context) {
    return const SidebarDashboardInset(isFloating: true);
  }
}
