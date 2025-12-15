import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';

class OnboardingScreen02 extends StatefulWidget {
  const OnboardingScreen02({super.key});

  @override
  State<OnboardingScreen02> createState() => _OnboardingScreen02State();
}

class _OnboardingScreen02State extends State<OnboardingScreen02> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24,vertical: 87),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset("assets/images/onboarding_image_02.png"),
                CustomText(
                  title: AppStrings.explore,
                  textSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10),
                CustomText(title: AppStrings.ourPlatform),
        
                ///==========this is for CustomButton design=====
                SizedBox(height: 80,),
                CustomButton(
                  text: AppStrings.getStarted,
                  color: Colors.blue,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  onTap: (){
                    Get.toNamed(AppRoute.signInScreen);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
