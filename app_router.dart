import 'package:go_router/go_router.dart';
import 'package:nexus_ai_pro/src/features/app_builder/presentation/app_builder_screen.dart';
import 'package:nexus_ai_pro/src/features/code_assistant/presentation/code_assistant_screen.dart';
import 'package:nexus_ai_pro/src/features/home/presentation/home_screen.dart';
import 'package:nexus_ai_pro/src/features/stem_learning/presentation/stem_detail_screen.dart';
import 'package:nexus_ai_pro/src/features/stem_learning/presentation/stem_learning_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/stem-learning',
        builder: (context, state) => const StemLearningScreen(),
        routes: [
          GoRoute(
            path: 'topic/:id',
            builder: (context, state) => StemDetailScreen(
              topicId: state.pathParameters['id']!,
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/code-assistant',
        builder: (context, state) => const CodeAssistantScreen(),
      ),
      GoRoute(
        path: '/app-builder',
        builder: (context, state) => const AppBuilderScreen(),
      ),
    ],
  );
}