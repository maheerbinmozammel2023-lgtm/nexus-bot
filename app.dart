import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_ai_pro/src/routes/app_router.dart';
import 'package:nexus_ai_pro/theme/app_theme.dart';

class NexusAIProApp extends StatelessWidget {
  const NexusAIProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Nexus AI Pro',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}