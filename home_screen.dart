import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_ai_pro/src/common/utils/constants.dart';
import 'package:nexus_ai_pro/src/common/widgets/custom_app_bar.dart';
import 'package:nexus_ai_pro/src/features/home/widgets/feature_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: AppConstants.appName),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Welcome to Nexus AI Pro!',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FeatureCard(
              title: 'STEM Learning',
              description: AppConstants.stemLearningDescription,
              icon: Icons.science,
              onTap: () => context.go('/stem-learning'),
            ),
            const SizedBox(height: 16),
            FeatureCard(
              title: 'Code Assistant',
              description: AppConstants.codeAssistantDescription,
              icon: Icons.code,
              onTap: () => context.go('/code-assistant'),
            ),
            const SizedBox(height: 16),
            FeatureCard(
              title: 'App Builder',
              description: AppConstants.appBuilderDescription,
              icon: Icons.build,
              onTap: () => context.go('/app-builder'),
            ),
          ],
        ),
      ),
    );
  }
}