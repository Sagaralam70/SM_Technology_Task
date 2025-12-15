import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/core/constants/app_color.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/screens/signin_signup_screen/controller/signIn_signup_screen_controller.dart';
import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';
import 'package:sm_tech_task/presentation/widgets/strength_bar.dart';
import '../../../widgets/custom_textfield.dart';
import '../controller/popup_controller/popup_show.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final Controller controller = Get.put(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 68),
          child: Form(
            key: controller.formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 24,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 24),
                CustomText(
                  title: AppStrings.welcomeToEduline,
                  textColor: AppColor.black,
                  fontWeight: FontWeight.bold,
                  textSize: 24,
                ),
                SizedBox(height: 8),
                CustomText(title: AppStrings.letsJoin, textSize: 14),
                SizedBox(height: 36),
                CustomText(
                  title: AppStrings.emailAddress,
                  textSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: controller.emailController,
                  hint: AppStrings.pristiaGmail,
                  borderColor: AppColor.black,
                  focusedBorderColor: AppColor.blue900,
                  validator: controller.validateEmail, // <-- validator add
                ),
                SizedBox(height: 16),
                CustomText(
                  title: AppStrings.fullName,
                  textSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: controller.emailController,
                  hint: AppStrings.pristiaCandra,
                  borderColor: AppColor.black,
                  focusedBorderColor: AppColor.blue900,
                ),
                SizedBox(height: 16),
                CustomText(
                  title: AppStrings.password,
                  textSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: controller.passwordController,
                  hint: AppStrings.password,
                  borderColor: AppColor.black,
                  focusedBorderColor: AppColor.blue900,
                  obscure: true,
                  validator: controller.validatePassword,
                ),

            SizedBox(height: 10,),
                PasswordStrengthBar(),




                ///======this is Button design=======
                SizedBox(height: 24),
                CustomButton(
                  text: AppStrings.label,
                  color: AppColor.blue900,
                  textStyle: TextStyle(color: AppColor.white, fontSize: 16),
                  onTap: () {
                    if (controller.formKey.currentState!.validate()) {
                      AppPopupController.showSuccessPopup(
                        title: AppStrings.successfullyRegistered,
                        message: AppStrings.yourAccount,
                        imagePath: "assets/images/success_popup.png",
                        buttonText: "Continue",
                        onButtonTap: () {
                          Get.toNamed(AppRoute.enableLocation);
                        },
                      );
                    }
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









