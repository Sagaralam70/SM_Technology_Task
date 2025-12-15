import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../AppRoute/app_route.dart';
import '../../../core/constants/app_color.dart';
import '../../../core/constants/app_string.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';
import '../signin_signup_screen/controller/signIn_signup_screen_controller.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final Controller controller = Get.put(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24,vertical: 60),
          child: Form(
            key: controller.formKey, // Form key added
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///=========this is for back icon========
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

                SizedBox(height: 40),
                ///=======this is for text design===========
                CustomText(
                  title: AppStrings.resetPassword,
                  textSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10,),
                Center(child: CustomText(title: AppStrings.yourPasswordMust)),

                ///======this is for new password===========
                CustomText(
                  title: AppStrings.newPassword,
                  textSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10,),
                CustomTextField(
                  controller: controller.passwordController,
                  hint: AppStrings.password,
                  borderColor: AppColor.black,
                  focusedBorderColor: AppColor.blue900,
                  obscure: true,
                  validator: controller.validatePassword, // validator added
                ),
                ///======this is for confirm password field=========
                SizedBox(height: 20,),
                CustomText(
                  title: AppStrings.confirmNewPassword,
                  textSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10,),
                CustomTextField(
                  controller: controller.passwordController,
                  hint: AppStrings.password,
                  borderColor: AppColor.black,
                  focusedBorderColor: AppColor.blue900,
                  obscure: true,
                  validator: controller.validatePassword, // validator added
                ),

                ///======this is for submit button=======
                SizedBox(height: 32,),
                CustomButton(
                  text: AppStrings.submit,
                  color: AppColor.blue900,
                  textStyle: TextStyle(color: AppColor.white, fontSize: 16),
                  onTap: () {
                    if(controller.formKey.currentState!.validate()){
                      Get.toNamed(AppRoute.varifyCode);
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
//
// import '../../../AppRoute/app_route.dart';
// import '../../../core/constants/app_color.dart';
// import '../../../core/constants/app_string.dart';
// import '../../widgets/custom_button.dart';
// import '../../widgets/custom_text.dart';
// import '../../widgets/custom_textfield.dart';
// import '../signin_signup_screen/controller/signIn_signup_screen_controller.dart';
//
// class ResetPasswordScreen extends StatefulWidget {
//   const ResetPasswordScreen({super.key});
//
//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
// }
//
// class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
//
//   final Controller controller = Get.put(Controller());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24,vertical: 60),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               ///=========this is for back icon========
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
//
//               SizedBox(height: 40),
//               ///=======this is for text design===========
//               CustomText(
//                 title: AppStrings.resetPassword,
//                 textSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//               SizedBox(height: 10,),
//             Center(child: CustomText(title: AppStrings.yourPasswordMust)),
//
//               ///======this is for new password===========
//               CustomText(
//                 title: AppStrings.newPassword,
//                 textSize: 14,
//                 fontWeight: FontWeight.bold,
//               ),
//               SizedBox(height: 10,),
//               CustomTextField(
//                 controller: controller.passwordController,
//                 hint: AppStrings.password,
//                 borderColor: AppColor.black,
//                 focusedBorderColor: AppColor.blue900,
//                 obscure: true,
//               ),
//               ///======this is for confirm passwoed field=========
//               SizedBox(height: 20,),
//               CustomText(
//                 title: AppStrings.confirmNewPassword,
//                 textSize: 14,
//                 fontWeight: FontWeight.bold,
//               ),
//               SizedBox(height: 10,),
//               CustomTextField(
//                 controller: controller.passwordController,
//                 hint: AppStrings.password,
//                 borderColor: AppColor.black,
//                 focusedBorderColor: AppColor.blue900,
//                 obscure: true,
//               ),
//
//               ///======this is for submit button=======
//               SizedBox(height: 32,),
//               CustomButton(
//                 text: AppStrings.submit,
//                 color: AppColor.blue900,
//                 textStyle: TextStyle(color: AppColor.white, fontSize: 16),
//                 onTap: () {
//                   Get.toNamed(AppRoute.varifyCode);
//                 },
//               ),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
