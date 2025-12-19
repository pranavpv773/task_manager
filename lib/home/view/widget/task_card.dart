import 'package:flutter/material.dart';
import 'package:task_manager/constants/app_images.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/sized_box.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.isDarkMode, required this.name, required this.index});
  final String name;
  final int index;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: !isDarkMode ? AppColor.white : AppColor.lightBlack,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDarkMode ? Color.fromARGB(37, 246, 246, 246) : Color.fromARGB(27, 0, 0, 0),
            blurRadius: 5,
            offset: Offset(0, 0.50),
            spreadRadius: 3,
          ),
        ],
      ),
      padding: EdgeInsets.all(18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(AppImages.gradientBg))),
                child: Icon(Icons.calendar_month, color: AppColor.white),
              ),
              SizeBoxV(10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text(
                    text: name,
                    color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                    size: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  SizeBoxH(2),
                  text(text: '2 Days ago', color: Color(0xffBFC8E8), size: 12, fontWeight: FontWeight.w600),
                ],
              ),
            ],
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: !isDarkMode ? AppColor.black : AppColor.white),
          ),
        ],
      ),
    );
  }
}
