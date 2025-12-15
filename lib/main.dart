import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/Language/language.dart';

import 'package:sm_tech_task/presentation/screens/splash_screen/splash_screen.dart';

import 'presentation/screens/select_language/choose_language.dart';
import 'Language/language_controller.dart'; // LanguageController import
import 'Language/language_controller.dart'; // Ensure LanguageBinding is available

void main() {
  // Initialize dependencies before running app
  LanguageBinding().dependencies();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale("en", "US"),
      fallbackLocale: const Locale("en", "US"),
      translations: Language(),
      home: SplashScreen(),
      getPages: AppRoute.routes,
    );
  }
}
