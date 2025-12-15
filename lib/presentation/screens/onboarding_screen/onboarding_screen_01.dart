import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/core/constants/app_color.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';

class OnboardingScreen01 extends StatefulWidget {
  const OnboardingScreen01({super.key});

  @override
  State<OnboardingScreen01> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<OnboardingScreen01> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24,vertical: 87),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset("assets/images/onboarding_image_01.png"),
              SizedBox(height: 10),
              Center(
                child: CustomText(
                  title: AppStrings.bestOnlineCourse,
                  textSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
        SizedBox(height: 10,),
        Center(child: CustomText(title: AppStrings.nowYouCan)),

        SizedBox(height: 60,),
              ///this is CustomButton design===========
              CustomButton(
                color: AppColor.blue900,
                text: AppStrings.next,
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColor.white,
                ),
                onTap: (){
                  Get.toNamed(AppRoute.onboardingScreen2);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
