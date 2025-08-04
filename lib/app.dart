/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-06-21 14:44:56
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/app.dart
 */

import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/routes/pages.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/logger.dart';
import 'package:f69_app/views/main/controllers/main_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kProfileMode;

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  List<NavigatorObserver> get navigatorObservers {
    if (defaultTargetPlatform == TargetPlatform.android && kProfileMode) {
      return [
        CustomNavigatorObserver(),
        FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance)
      ];
    }
    return [CustomNavigatorObserver()];
  }

  @override
  Widget build(BuildContext context) {
    const initialRoute = Routes.launch;
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      child: GetMaterialApp(
        theme: ThemeData(
          primaryColor: Colors.black,
          scaffoldBackgroundColor: Styles.color.bgColor,
          textTheme: TextTheme(
            bodySmall: TextStyle(color: Styles.color.whiteText),
            bodyLarge: TextStyle(color: Styles.color.whiteText),
            bodyMedium: TextStyle(color: Styles.color.whiteText),
          ),
          actionIconTheme: ActionIconThemeData(
              backButtonIconBuilder: (_) =>
                  const Icon(Icons.arrow_back_ios_new)),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            // scrolledUnderElevation: 0.0,
            backgroundColor: Styles.color.bgColor,
            titleTextStyle: TextStyle(
              fontSize: 22, // Styles.fontSize.appBarTitle,
              color: Styles.color.appBarIconColor,
              fontWeight: FontWeight.bold,
            ),
            elevation: 0.01,
            shadowColor: Colors.white.withOpacity(0.5),
            iconTheme: IconThemeData(color: Styles.color.appBarIconColor),
            actionsIconTheme:
                IconThemeData(color: Styles.color.appBarIconColor),
            toolbarTextStyle: TextStyle(color: Styles.color.whiteText),
          ),
        ),
        initialRoute: initialRoute,
        getPages: Pages.pages,
        navigatorObservers: navigatorObservers,
        builder: (context, child) {
          return FlutterSmartDialog(child: child);
        },
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  @override
  void didPop(Route route, Route? previousRoute) {
    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }
    final index = mainvc?.currentIndex.value;
    if (index == MainController.mineIndex &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith("/home/")) {
      Get.find<UserService>().updateAll();
    }
    super.didPop(route, previousRoute);
  }
}
