import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';

import '../../../Language/language_controller.dart';
import '../../../core/constants/app_color.dart';

class LanguagePage extends StatelessWidget {
  final LanguageController controller = Get.find<LanguageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("language".tr)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: ListView(
          children: [
            SizedBox(height: 20),
            Center(
              child: CustomText(
                title: AppStrings.enableLocation,
                textSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Center(child: CustomText(title: AppStrings.discoverWhat)),

            SizedBox(height: 30),
            Text(
              "Select The Text:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            ListTile(
              title: const Text("English"),
              onTap: () {
                controller.changeLanguage("en", "US");
                Get.back();
              },
            ),
            ListTile(
              title: const Text("বাংলা"),
              onTap: () {
                controller.changeLanguage("bn", "BD");
                Get.back();
              },
            ),
            ListTile(
              title: const Text("Bahasa Indonesia"),
              onTap: () {
                controller.changeLanguage("id", "ID");
                Get.back();
              },
            ),
            ListTile(
              title: const Text("دری (Afghanistan)"),
              onTap: () {
                controller.changeLanguage("fa", "AF");
                Get.back();
              },
            ),
            SizedBox(height: 50,),
            CustomButton(
              text: AppStrings.continu,
              color: AppColor.blue900,
              textStyle: TextStyle(color: AppColor.white, fontSize: 14),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
