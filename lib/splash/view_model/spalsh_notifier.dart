import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/constants/router.dart';

class SpalshNotifier extends ChangeNotifier {
  Future<void> changeScreen(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 3));

    context.goNamed(AppRouter.home);
  }
}
