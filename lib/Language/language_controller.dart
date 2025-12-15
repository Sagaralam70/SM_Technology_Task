import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  void changeLanguage(String langCode, String countryCode) {
    var locale = Locale(langCode, countryCode);
    Get.updateLocale(locale);
  }
}

// Dependency Injection initialization
class LanguageBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<LanguageController>()) {
      Get.put<LanguageController>(LanguageController());
    }
  }
}
