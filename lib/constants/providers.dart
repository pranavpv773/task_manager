import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:task_manager/constants/theme/view_model/theme_notifier.dart';
import 'package:task_manager/create_task/view_model/create_task_notifier.dart';
import 'package:task_manager/home/view_model/home_notifier.dart';
import 'package:task_manager/splash/view_model/spalsh_notifier.dart';

class Providers {
  final List<SingleChildWidget> providers = [
    ChangeNotifierProvider(
      create: (context) {
        return SpalshNotifier();
      },
    ),
    ChangeNotifierProvider(
      create: (context) {
        return ThemeNotifier();
      },
    ),
    ChangeNotifierProvider(
      create: (context) {
        return HomeNotifier();
      },
    ),
    ChangeNotifierProvider(
      create: (context) {
        return CreateTaskNotifier();
      },
    ),
  ];
}
