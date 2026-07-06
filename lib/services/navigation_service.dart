import 'package:get/get.dart';
import 'package:sdtps_2f/routes/app_routes.dart';

class NavigationService {
  void toLogin() => Get.offAllNamed(AppRoutes.login);
  void toRegister() => Get.toNamed(AppRoutes.register);
  void toForgetPassword() => Get.toNamed(AppRoutes.forgetPassword);
  void toUserProfile() => Get.toNamed(AppRoutes.userProfile);
  void toOtherInfo() => Get.toNamed(AppRoutes.otherInfo);
  void toHome() => Get.offAllNamed(AppRoutes.home);
  void toVerifyCode() => Get.toNamed(AppRoutes.verifyCode);
  void goBack() => Get.back();
}