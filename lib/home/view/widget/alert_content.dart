import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/sized_box.dart';
import 'package:task_manager/home/view_model/home_notifier.dart';

class AlertContent extends StatelessWidget {
  const AlertContent({super.key, required this.isDarkMode});

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeNotifier>(
      builder: (context, notifier, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                notifier.setUpdateStatus("Pending");
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColor.red),
                ),
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    text(
                      text: 'Pending',
                      color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                      size: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    notifier.updateStatus == 'Pending'
                        ? Icon(Icons.check_circle_outline_outlined, color: Colors.red)
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ),
            SizeBoxH(10),
            GestureDetector(
              onTap: () {
                notifier.setUpdateStatus("Ongoing");
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.orange),
                ),
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    text(
                      text: 'Ongoing',
                      color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                      size: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    // 'Ongoing Task', 'Pending Task', 'Completed Task'
                    notifier.updateStatus == 'Ongoing'
                        ? Icon(Icons.check_circle_outline_outlined, color: Colors.orange)
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ),
            SizeBoxH(10),
            GestureDetector(
              onTap: () {
                notifier.setUpdateStatus("Completed");
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColor.green),
                ),
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    text(
                      text: 'Completed',
                      color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                      size: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    notifier.updateStatus == 'Completed'
                        ? Icon(Icons.check_circle_outline_outlined, color: AppColor.green)
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
