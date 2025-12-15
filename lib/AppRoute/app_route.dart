import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:sm_tech_task/presentation/screens/select_language/choose_language.dart';
import 'package:sm_tech_task/presentation/screens/enable_location/enable_location.dart';
import 'package:sm_tech_task/presentation/screens/forgot_password_flow/forgot_password.dart';
import 'package:sm_tech_task/presentation/screens/forgot_password_flow/reset_password_screen.dart';
import 'package:sm_tech_task/presentation/screens/forgot_password_flow/verify_code_screen.dart';
import 'package:sm_tech_task/presentation/screens/onboarding_screen/onboarding_screen_01.dart';
import 'package:sm_tech_task/presentation/screens/onboarding_screen/onboarding_screen_02.dart';
import 'package:sm_tech_task/presentation/screens/signin_signup_screen/sign_in_screen/sign_in_screen.dart';
import 'package:sm_tech_task/presentation/screens/signin_signup_screen/sign_up_screen/sign_up_screen.dart';

class AppRoute {
  static const String chooseLanguage = "/chooseLanguage";
  static const String onboardingScreen1 = "/onboardingScreen1";
  static const String onboardingScreen2 = "/OnboardingScreen2";
  static const String signInScreen = "/signInScreen";
  static const String signUpScreen = "/signUpScreen";
  static const String forgotPassword = "/forgotPassword";
  static const String resetPasswordScreen = "/resetPasswordScreen";
  static const String varifyCode = "/varifyCode";
  static const String enableLocation = "/enableLocation";
  static const String languagePage = "/languagePage";


  static List<GetPage> routes = [
    GetPage(name: chooseLanguage, page: () => LanguagePage()),
    GetPage(name: onboardingScreen1, page: () => OnboardingScreen01()),
    GetPage(name: onboardingScreen2, page: () => OnboardingScreen02()),
    GetPage(name: signInScreen, page: () => SignInScreen()),
    GetPage(name: signUpScreen, page: () => SignUpScreen()),
    GetPage(name: forgotPassword, page: () => ForgotPassword()),
    GetPage(name: resetPasswordScreen, page: () => ResetPasswordScreen()),
    GetPage(name: varifyCode, page: () => VarifyCode()),
    GetPage(name: enableLocation, page: () => EnableLocation()),
    GetPage(name: languagePage, page: () => LanguagePage()),

  ];
}
