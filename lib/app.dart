import 'package:lux_blocks/lux_blocks.dart';
import 'package:flutter/material.dart';
import 'navigation/app_router.dart';

class BlocksApp extends StatelessWidget {
  const BlocksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Blocks UI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
