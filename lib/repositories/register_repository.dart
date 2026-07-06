import 'package:sdtps_2f/models/auth/registraion/localModel/other_info_model.dart';
import 'package:sdtps_2f/models/auth/registraion/localModel/user_profile_model.dart';
import 'package:sdtps_2f/models/auth/registraion/localModel/verify_code_model.dart';

class RegisterRepository {
  Future<bool> registerUser(UserProfileModel user) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> registerOtherInfo(OtherInfoModel info) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> verifyCode(VerifyCodeModel model) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      rethrow;
    }
  }
}