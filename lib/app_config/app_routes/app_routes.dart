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

      GoRoute(path: RouteNames.splash, builder: (context, state) => const SplashScreen(),),

   GoRoute(path: RouteNames.home, builder: (context, state) => const HomePage(),),
   GoRoute(path: RouteNames.addEditTask, builder: (context, state) => const AddEditTaskPage(),),
    ],
  );
}