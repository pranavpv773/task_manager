import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/extensions.dart';
import 'package:task_manager/constants/hive_variables.dart';
import 'package:task_manager/constants/providers.dart';
import 'package:task_manager/constants/router.dart';
import 'package:task_manager/constants/theme/view_model/theme_notifier.dart';
import 'package:task_manager/create_task/model/task_model.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskModelAdapter());
  await Hive.openBox<TaskModel>(HiveBox.userHiveBox);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: Providers().providers,
      builder: (context, child) {
        final themeNotifier = Provider.of<ThemeNotifier>(context);
        return LayoutBuilder(
          builder: (context, constraints) => OrientationBuilder(
            builder: (context, orientation) {
              Responsive().init(constraints, orientation);
              return MaterialApp.router(
                title: 'Task Management',
                debugShowCheckedModeBanner: false,
                routeInformationProvider: AppRouter.router.routeInformationProvider,
                routeInformationParser: AppRouter.router.routeInformationParser,
                routerDelegate: AppRouter.router.routerDelegate,
                darkTheme: ThemeData(
                  appBarTheme: AppBarTheme(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    elevation: 8.0,
                    actionsIconTheme: IconThemeData(color: AppColor.yellow),
                    centerTitle: true, // Center the title
                    titleTextStyle: TextStyle(
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      color: Colors.white,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  scaffoldBackgroundColor: AppColor.black,
                  textTheme: TextTheme(bodyMedium: TextStyle(color: AppColor.textWhite)),
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                ),

                theme: ThemeData(
                  appBarTheme: AppBarTheme(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.white,
                    elevation: 8.0,
                    actionsIconTheme: IconThemeData(color: AppColor.black),
                    centerTitle: true, // Center the title
                    titleTextStyle: TextStyle(
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      color: Colors.black,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  textTheme: TextTheme(bodyMedium: TextStyle(color: AppColor.black)),
                  datePickerTheme: DatePickerThemeData(backgroundColor: AppColor.white),
                  scaffoldBackgroundColor: AppColor.white,
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                ),
                themeMode: themeNotifier.themeMode,
              );
            },
          ),
        );
      },
    );
  }
}
