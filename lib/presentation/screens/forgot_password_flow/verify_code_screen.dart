import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:pinput/pinput.dart';
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';

import '../../../core/constants/app_color.dart';
import '../../widgets/custom_button.dart';

class VarifyCode extends StatefulWidget {
  const VarifyCode({super.key});

  @override
  State<VarifyCode> createState() => _VarifyCodeState();
}

class _VarifyCodeState extends State<VarifyCode> {
  //+++++++ timer variable ++++++++
  int secondsRemaining = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  //+++++++ start timer ++++++++
  void startTimer() {
    timer?.cancel();
    secondsRemaining = 60;
    setState(() {});

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining == 0) {
        timer.cancel();
        setState(() {});
      } else {
        setState(() {
          secondsRemaining--;
        });
      }
    });
  }

  //+++++++ time format ++++++++
  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  //+++++++ Success popup function ++++++++
  void showSuccessPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/icon/forgot_password_icon.png', fit: BoxFit.cover),
                const SizedBox(height: 20),

                //+++++++ title ++++++++
                CustomText(title: AppStrings.success,textSize: 24,fontWeight: FontWeight.bold,),


                const SizedBox(height: 8),

                //+++++++ subtitle ++++++++
                Text(AppStrings.yourPasswordIs),

                const SizedBox(height: 24),

                //+++++++ continue button ++++++++
                SizedBox(
                  /// +++++++++++ CUSTOM BUTTON ++++++++++
                  child: CustomButton(
                    text: AppStrings.continu,
                    color: AppColor.blue900,
                    onTap: (){
                      Get.toNamed(AppRoute.signInScreen);
                      
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
            padding: const EdgeInsets.only(top: 50, left: 24, right: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //+++++++ this is a back icon ++++++++
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Image.asset('assets/icon/back_icon.png'),
                ),

                const SizedBox(height: 20),

                //+++++++ title text ++++++++
                Center(
                  child: Text(
                    AppStrings.verifyCode,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                //+++++++ subtitle text ++++++++
                Center(child: Text(AppStrings.pleaseEnterTheCode)),

                const SizedBox(height: 44),

                //+++++++ OTP input field ++++++++
                Center(
                  child: Pinput(
                    length: 4,
                    onCompleted: (value) {
                      showSuccessPopup();
                    },
                  ),
                ),

                const SizedBox(height: 24),

                //+++++++ resend code timer ++++++++
                Center(
                  child: secondsRemaining > 0
                      ? Text(
                    "Resend code in ${formatTime(secondsRemaining)}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                      : GestureDetector(
                    onTap: () {
                      startTimer();
                      Get.toNamed(AppRoute.signInScreen);
                    },
                    child: const Text(
                      "Resend Code",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            ),
        );
    }
}