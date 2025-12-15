import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/core/constants/app_color.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/screens/signin_signup_screen/controller/signIn_signup_screen_controller.dart';
import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';
import 'package:sm_tech_task/presentation/widgets/custom_textfield.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final Controller controller = Get.put(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Form(
            key: controller.formKey, // Form key added for validator
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///=====this is for back icon design=========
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
                SizedBox(height: 12,),

                Center(
                  child: CustomText(
                    title: AppStrings.forgotPassword,
                    textSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Center(child: CustomText(title: AppStrings.enterYourEmail)),

                ///=======this is email address text and text field design====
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
                  validator: controller.validateEmail, // validator added
                ),

                SizedBox(height: 40,),
                CustomButton(
                  text: AppStrings.continu,
                  color: AppColor.blue900,
                  textStyle: TextStyle(color: AppColor.white, fontSize: 14),
                  onTap: () {
                    if(controller.formKey.currentState!.validate()){
                      Get.toNamed(AppRoute.resetPasswordScreen);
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















// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:sm_tech_task/AppRoute/app_route.dart';
// import 'package:sm_tech_task/core/constants/app_color.dart';
// import 'package:sm_tech_task/core/constants/app_string.dart';
// import 'package:sm_tech_task/presentation/screens/signin_signup_screen/controller/signIn_signup_screen_controller.dart';
// import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
// import 'package:sm_tech_task/presentation/widgets/custom_text.dart';
// import 'package:sm_tech_task/presentation/widgets/custom_textfield.dart';
//
// class ForgotPassword extends StatefulWidget {
//   const ForgotPassword({super.key});
//
//   @override
//   State<ForgotPassword> createState() => _ForgotPasswordState();
// }
//
// class _ForgotPasswordState extends State<ForgotPassword> {
//   final Controller controller = Get.put(Controller());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24, vertical: 60),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               ///=====this is for back icon design=========
//               GestureDetector(
//                 onTap: () {
//                   Get.back();
//                 },
//                 child: Icon(
//                   Icons.arrow_back_ios,
//                   size: 24,
//                   color: Colors.black,
//                 ),
//               ),
//               SizedBox(height: 12,),
//
//               Center(
//                 child: CustomText(
//                   title: AppStrings.forgotPassword,
//                   textSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Center(child: CustomText(title: AppStrings.enterYourEmail)),
//
//               ///=======this is email address text and text field design====
//               SizedBox(height: 36),
//               CustomText(
//                 title: AppStrings.emailAddress,
//                 textSize: 14,
//                 fontWeight: FontWeight.bold,
//               ),
//               SizedBox(height: 10),
//               CustomTextField(
//                 controller: controller.emailController,
//                 hint: AppStrings.pristiaGmail,
//               ),
//
//               SizedBox(height: 40,),
//               CustomButton(
//                 text: AppStrings.continu,
//                 color: AppColor.blue900,
//                 textStyle: TextStyle(color: AppColor.white, fontSize: 14),
//                 onTap: () {
//                   Get.toNamed(AppRoute.resetPasswordScreen);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
