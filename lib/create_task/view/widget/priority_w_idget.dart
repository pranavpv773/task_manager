import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/sized_box.dart';
import 'package:task_manager/constants/theme/view_model/theme_notifier.dart';
import 'package:task_manager/create_task/view_model/create_task_notifier.dart';

class PriorityWIdget extends StatelessWidget {
  final String priority;
  const PriorityWIdget({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    bool isDarkMode = themeNotifier.themeMode == ThemeMode.dark;
    return Row(
      children: [
        Consumer<CreateTaskNotifier>(
          builder: (context, notifier, child) {
            return GestureDetector(
              onTap: () {
                notifier.setPriorityStatus(priority);
              },
              child: Container(
                height: 24,
                width: 24,
                decoration: BoxDecoration(
                  color: notifier.priorityStatus == priority
                      ? AppColor.primary
                      : isDarkMode
                      ? AppColor.black60
                      : AppColor.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: notifier.priorityStatus == priority ? AppColor.primary : AppColor.black40),
                ),
                child: notifier.priorityStatus == priority ? Icon(Icons.check, size: 16, color: AppColor.white) : null,
              ),
            );
          },
        ),
        SizeBoxV(12),
        text(text: priority, size: 14, fontWeight: FontWeight.w500),
      ],
    );
  }
}
