import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_tech_task/AppRoute/app_route.dart';
import 'package:sm_tech_task/core/constants/app_color.dart';
import 'package:sm_tech_task/core/constants/app_string.dart';
import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
import 'package:sm_tech_task/presentation/widgets/custom_text.dart';
import 'package:sm_tech_task/presentation/widgets/custom_textfield.dart';
import 'package:sm_tech_task/presentation/widgets/remember_me_button.dart';

import '../controller/signIn_signup_screen_controller.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final Controller controller = Get.put(Controller());
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 80),
            child: Form(
              key: controller.formKey, // Form key added for validator
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                      child: Image.asset(
                        "assets/images/singIn_screen_image.png",
                      )),
                  SizedBox(height: 10),
                  Center(
                    child: CustomText(
                      title: AppStrings.welcomeBack,
                      textSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),

                  Center(
                    child: CustomText(
                      title: AppStrings.pleaseLogin,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  ///=========this is email text and email text field design===============
                  SizedBox(height: 40),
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
                    validator: controller.validateEmail, // validator added
                  ),
                  SizedBox(height: 16),

                  ///=========this is password text and password field design======
                  CustomText(title: AppStrings.password, textSize: 14),
                  SizedBox(height: 10),
                  CustomTextField(
                    controller: controller.passwordController,
                    hint: AppStrings.password,
                    borderColor: AppColor.black,
                    focusedBorderColor: AppColor.blue900,
                    obscure: true,
                    validator: controller.validatePassword, // validator added
                  ),

                  ///=======this is for the remember me button design====
                  SizedBox(
                    height: 16,
                  ),
                  Column(
                    children: [
                      RememberMeButton(
                        value: rememberMe,
                        onChanged: (val) {
                          setState(() {
                            rememberMe = val ?? false;
                          });
                        },
                        onForgotTap: () {
                          Get.toNamed(AppRoute.forgotPassword);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 24),

                  ///========this is sign in button design=============
                  CustomButton(
                    text: AppStrings.signIn,
                    color: AppColor.blue900,
                    textStyle:
                    TextStyle(color: AppColor.white, fontSize: 16),
                    onTap: () {
                      if (controller.formKey.currentState!.validate()) {
                        Get.toNamed(AppRoute.signUpScreen);
                      }
                    },
                  ),
                  SizedBox(height: 16),

                  ///=============this is text design======
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        title: AppStrings.newToTheory,
                        textSize: 14,
                        textColor: AppColor.black,
                      ),
                      SizedBox(width: 2),
                      CustomText(
                        title: AppStrings.createAccount,
                        textSize: 14,
                        textColor: AppColor.blue900,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}















// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sm_tech_task/AppRoute/app_route.dart';
// import 'package:sm_tech_task/core/constants/app_color.dart';
// import 'package:sm_tech_task/core/constants/app_string.dart';
// import 'package:sm_tech_task/presentation/widgets/custom_button.dart';
// import 'package:sm_tech_task/presentation/widgets/custom_text.dart';
// import 'package:sm_tech_task/presentation/widgets/custom_textfield.dart';
// import 'package:sm_tech_task/presentation/widgets/remember_me_button.dart';
//
// import '../controller/signIn_signup_screen_controller.dart';
//
// class SignInScreen extends StatefulWidget {
//   const SignInScreen({super.key});
//
//   @override
//   State<SignInScreen> createState() => _SignInScreenState();
// }
//
// class _SignInScreenState extends State<SignInScreen> {
//   final Controller controller = Get.put(Controller());
//   bool rememberMe = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 24,vertical: 80),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Center(child: Image.asset("assets/images/singIn_screen_image.png",)),
//                 SizedBox(height: 10),
//                 Center(
//                   child: CustomText(
//                     title: AppStrings.welcomeBack,
//                     textSize: 32,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: 8),
//
//                 Center(
//                   child: CustomText(
//                     title: AppStrings.pleaseLogin,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//
//                 ///=========this is email text and email text field design===============
//                 SizedBox(height: 40),
//                 CustomText(
//                   title: AppStrings.emailAddress,
//                   textSize: 14,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 SizedBox(height: 10),
//                 CustomTextField(
//                   controller: controller.emailController,
//                   hint: AppStrings.pristiaGmail,
//                   borderColor: AppColor.black,
//                   focusedBorderColor: AppColor.blue900,
//                 ),
//                 SizedBox(height: 16),
//
//                 ///=========this is password text and password field design======
//                 CustomText(title: AppStrings.password, textSize: 14),
//
//                 SizedBox(height: 10),
//                 CustomTextField(
//                   controller: controller.passwordController,
//                   hint: AppStrings.password,
//                   borderColor: AppColor.black,
//                   focusedBorderColor: AppColor.blue900,
//                   obscure: true,
//                 ),
//
//                 ///=======this is for the remember me button design====
//             SizedBox(height: 16,),
//             Column(
//               children: [
//               RememberMeButton(
//               value: rememberMe,
//               onChanged: (val) {
//                 setState(() {
//                   rememberMe = val ?? false;
//                 });
//               },
//               onForgotTap: () {
//                 Get.toNamed(AppRoute.forgotPassword);
//
//               },
//             ),
//             ],
//         ),
//                 SizedBox(height: 24),
//
//                 ///========this is sign in button design=============
//                 CustomButton(
//                   text: AppStrings.signIn,
//                   color: AppColor.blue900,
//                   textStyle: TextStyle(color: AppColor.white, fontSize: 16),
//                   onTap: () {
//                     Get.toNamed(AppRoute.signUpScreen);
//                   },
//                 ),
//                 SizedBox(height: 16),
//
//                 ///=============this is text design======
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CustomText(
//                       title: AppStrings.newToTheory,
//                       textSize: 14,
//                       textColor: AppColor.black,
//                     ),
//                     SizedBox(width: 2),
//                     CustomText(
//                       title: AppStrings.createAccount,
//                       textSize: 14,
//                       textColor: AppColor.blue900,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
