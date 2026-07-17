import 'package:blocks_flutter/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// App-level router — will expand as more blocks are added
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),

    // ── Dialogs ──────────────────────────────────────────────────
    GoRoute(
      path: '/dialogs',
      builder: (context, state) => const _ComingSoonScreen(title: 'Dialogs'),
      routes: [
        GoRoute(
          path: '01',
          builder: (context, state) =>
              const _ComingSoonScreen(title: 'Dialog Confirmation'),
        ),
      ],
    ),

    // ── Login ─────────────────────────────────────────────────────
    GoRoute(
      path: '/login',
      builder: (context, state) =>
          const _ComingSoonScreen(title: 'Login & Signup'),
    ),

    // ── Stats ─────────────────────────────────────────────────────
    GoRoute(
      path: '/stats',
      builder: (context, state) => const _ComingSoonScreen(title: 'Stats'),
    ),

    // ── Onboarding ────────────────────────────────────────────────
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const _ComingSoonScreen(title: 'Onboarding'),
    ),

    // ── Forms ─────────────────────────────────────────────────────
    GoRoute(
      path: '/forms',
      builder: (context, state) =>
          const _ComingSoonScreen(title: 'Form Layout'),
    ),

    // ── File Upload ───────────────────────────────────────────────
    GoRoute(
      path: '/file-upload',
      builder: (context, state) =>
          const _ComingSoonScreen(title: 'File Upload'),
    ),

    // ── Tables ───────────────────────────────────────────────────
    GoRoute(
      path: '/tables',
      builder: (context, state) => const _ComingSoonScreen(title: 'Tables'),
    ),

    // ── AI Chat ───────────────────────────────────────────────────
    GoRoute(
      path: '/ai',
      builder: (context, state) => const _ComingSoonScreen(title: 'AI Chat'),
    ),

    // ── Sidebar ───────────────────────────────────────────────────
    GoRoute(
      path: '/sidebar',
      builder: (context, state) => const _ComingSoonScreen(title: 'Sidebar'),
    ),

    // ── Grid List ─────────────────────────────────────────────────
    GoRoute(
      path: '/grid-list',
      builder: (context, state) => const _ComingSoonScreen(title: 'Grid List'),
    ),

    // ── Command Menu ──────────────────────────────────────────────
    GoRoute(
      path: '/command-menu',
      builder: (context, state) =>
          const _ComingSoonScreen(title: 'Command Menu'),
    ),
  ],
);

/// Placeholder screen shown for routes not yet implemented
class _ComingSoonScreen extends StatelessWidget {
  final String title;
  const _ComingSoonScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          'Coming soon...',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
