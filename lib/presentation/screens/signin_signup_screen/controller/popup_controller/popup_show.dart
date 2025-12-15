import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/constants/app_color.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_text.dart';

class AppPopupController {

  /// ================= SUCCESS POPUP =================
  static void showSuccessPopup({
    required String title,
    required String message,
    required String imagePath,
    String buttonText = "Continue",
    VoidCallback? onButtonTap,
  }) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// ===== image =====
              Image.asset(
                "assets/icon/success_login_icon.png",
                height: 120,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 20),

              /// ===== title =====
              CustomText(
                title: title,
                textSize: 20,
                fontWeight: FontWeight.bold,
              ),

              const SizedBox(height: 8),

              /// ===== message =====
              CustomText(
                title: message,
                textSize: 14,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 24),

              /// ===== button =====
              CustomButton(
                text: buttonText,
                color: AppColor.blue900,
                textStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
                onTap: () {
                  Get.back(); // popup close
                  if (onButtonTap != null) {
                    onButtonTap();
                  }
                },
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
}
