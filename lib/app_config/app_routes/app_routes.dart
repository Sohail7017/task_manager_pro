import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/app_config/app_routes/routes_name.dart';
import 'package:task_manager/features/task/presentation/pages/add_edit_task_page.dart';

import '../../features/splash/presentation/pages/splash_screen.dart';
import '../../features/task/presentation/pages/home_page.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    routes: [

      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: RouteNames.home,
        pageBuilder: (context, state) => _buildTransition(
          state,
          const HomePage(),
        ),
      ),

      GoRoute(
        path: RouteNames.addEditTask,
        pageBuilder: (context, state) => _buildTransition(
          state,
          const AddEditTaskPage(),
        ),
      ),
    ],
  );

  static CustomTransitionPage _buildTransition(
      GoRouterState state,
      Widget child,
      ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 350),
      reverseTransitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder:
          (context, animation, secondaryAnimation, child) {

        const begin = Offset(0, 0.12);
        const end = Offset.zero;

        final curve = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        return FadeTransition(
          opacity: curve,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: begin,
              end: end,
            ).animate(curve),
            child: child,
          ),
        );
      },
    );
  }
}