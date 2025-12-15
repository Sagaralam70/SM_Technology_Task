import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';

import '../../../core/constants/app_color.dart';
import '../../widgets/custom_button.dart';

class EnableLocation extends StatefulWidget {
  const EnableLocation({super.key});

  @override
  State<EnableLocation> createState() => _EnableLocationState();
}

class _EnableLocationState extends State<EnableLocation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 218),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset("assets/images/location_image.png",height: 120,),
            SizedBox(height: 10,),
            Center(
              child: CustomText(
                title: AppStrings.enableLocation,
                textSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12,),
            CustomText(title: AppStrings.kindlyAllow),

            SizedBox(height: 28,),
            CustomButton(
              text: AppStrings.enable,
              color: AppColor.blue900,
              textStyle: TextStyle(color: AppColor.white, fontSize: 14),
              onTap: () {
                Get.toNamed(AppRoute.languagePage);
              },
            ),

            SizedBox(height: 24,),
            CustomText(title: AppStrings.skipNotNow,
              fontWeight: FontWeight.bold,
              textSize: 16,)
          ],
        ),
      ),
    );
  }
}
