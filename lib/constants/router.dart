import 'package:go_router/go_router.dart';
import 'package:task_manager/create_task/view/create_task_view.dart';
import 'package:task_manager/home/view/home_view.dart';
import 'package:task_manager/search/view/search_view.dart';
import 'package:task_manager/splash/view/spalsh_view.dart';

class AppRouter {
  static const String initial = '/';

  static const String home = '/home';
  static const String createTask = '/createTask';
  static const String searchTask = '/searchTask';

  static final _router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(name: initial, path: initial, builder: (context, state) => const SpalshView()),
      GoRoute(name: home, path: home, builder: (context, state) => const HomeView()),
      GoRoute(name: createTask, path: createTask, builder: (context, state) => const CreateTaskView()),
      GoRoute(name: searchTask, path: searchTask, builder: (context, state) => const SearchView()),
    ],
  );

  static GoRouter get router => _router;
}
