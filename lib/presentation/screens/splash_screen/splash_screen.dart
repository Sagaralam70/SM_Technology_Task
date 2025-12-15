import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/screens/onboarding_screen/onboarding_screen_01.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
@override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => const OnboardingScreen01());
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
Image.asset("assets/images/splash_image.png",width: 80,),
          SizedBox(height: 20,),
          Center(
            child: CustomText(
              title: AppStrings.theoryTest,
              textSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10,),
          CustomText(title: AppStrings.iMustWrite),
          SizedBox(height: 60,),
          CircularProgressIndicator(),
        ],
      ),
    );
  }
}
