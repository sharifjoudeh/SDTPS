import 'package:get/get.dart';
import 'package:sdtps_2f/views/screens/auth/forget_password_page.dart';
import 'package:sdtps_2f/views/screens/auth/login_page.dart';
import 'package:sdtps_2f/views/screens/auth/registration/localView/other_info_page.dart';
import 'package:sdtps_2f/views/screens/auth/registration/localView/user_profile_page.dart';
import 'package:sdtps_2f/views/screens/auth/registration/localView/verify_code.dart';
import 'package:sdtps_2f/views/screens/auth/registration/register_page.dart';
import 'package:sdtps_2f/views/screens/home/home_page.dart';

class AppRoutes {
  static const String home = '/home';
  static const String login = '/login';
  static const String forgetPassword = '/forget-password';
  static const String register = '/register';

  static const String userProfile = '/user-profile';
  static const String otherInfo = '/other-info';
  static const String verifyCode = '/verify-code';

  static final routes = [
    GetPage(name: home, page: () => const Homepage()),
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: forgetPassword, page: () => const ForgetPasswordPage()),
    GetPage(name: register, page: () => const RegisterPage()),

    GetPage(name: userProfile, page: () => const UserProfilePage()),
    GetPage(name: otherInfo, page: () => const OtherInfoPage()),
    GetPage(name: verifyCode, page: () => const VerifyCodePage()),
  ];
}