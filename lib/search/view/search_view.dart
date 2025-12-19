import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/extensions.dart';
import 'package:task_manager/constants/router.dart';
import 'package:task_manager/constants/sized_box.dart';
import 'package:task_manager/constants/theme/view_model/theme_notifier.dart';
import 'package:task_manager/home/view/widget/task_card.dart';
import 'package:task_manager/home/view_model/home_notifier.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    bool isDarkMode = themeNotifier.themeMode == ThemeMode.dark;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        centerTitle: false,
        title: text(text: 'Search', size: 24, fontWeight: FontWeight.w900),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
        onPressed: () {
          context.pushNamed(AppRouter.createTask);
        },
        child: Icon(Icons.add_rounded),
      ),

      body: SingleChildScrollView(
        child: RefreshIndicator(
          onRefresh: () async {
            return context.read<HomeNotifier>().loadTasks();
          },
          child: Consumer<HomeNotifier>(
            builder: (context, notifier, child) {
              return Column(
                children: [
                  SizeBoxH(20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: buildCommonTextFormField(
                      onChanged: (_) {
                        notifier.searchFunction();
                      },
                      bgColor: Colors.transparent,
                      hintText: "Search Task",
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      controller: notifier.searchQuery,
                      context: context,
                      radius: 10,
                    ),
                  ),
                  SizeBoxH(20),
                  ListView.separated(
                    padding: EdgeInsets.only(bottom: 16, left: 16, right: 16),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = notifier.searchTasks[index];
                      return ZoomIn(
                        child: TaskCard(
                          task: item,
                          currentStatus: item.currentStatus,
                          isDarkMode: isDarkMode,
                          name: item.name.capitalizeFirstLetter(),
                          index: index,
                          days: notifier.getDaysFromToday(item.endDate),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizeBoxH(16),
                    itemCount: notifier.searchTasks.length,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
