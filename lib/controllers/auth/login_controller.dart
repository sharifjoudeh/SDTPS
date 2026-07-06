import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/core/utils/error_handler.dart';
import 'package:sdtps_2f/models/auth/login_model.dart';
import 'package:sdtps_2f/repositories/auth_repository.dart';
import 'package:sdtps_2f/services/navigation_service.dart';

class LoginController extends GetxController {
  final LoginModel model = LoginModel();
  final AuthRepository _repository = AuthRepository();
  final NavigationService _navigation = NavigationService();

  var isLoading = false.obs;
  var obscurePassword = true.obs;
  var usernameError = ''.obs;
  var passwordError = ''.obs;

  void updateUsername(String value) {
    model.username = value;
    usernameError.value = '';
  }

  void updatePassword(String value) {
    model.password = value;
    passwordError.value = '';
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  bool _validate() {
    usernameError.value = '';
    passwordError.value = '';
    bool valid = true;

    if (model.username.isEmpty) {
      usernameError.value = 'Enter your username';
      valid = false;
    }
    if (model.password.isEmpty) {
      passwordError.value = 'Enter your password';
      valid = false;
    }
    return valid;
  }

  Future<void> login() async {
    if (!_validate()) return;

    isLoading.value = true;
    try {
      final success = await _repository.login(model);
      if (success) {
        ErrorHandler.showSuccess('Login Successful!');
        _navigation.toHome();
      } else {
        ErrorHandler.showError('Sdtps Login failed');
      }
    } catch (e) {
      ErrorHandler.showError('Sdtps Login failed');
    } finally {
      isLoading.value = false;
    }
  }

  void forgotPassword() => _navigation.toForgetPassword();
  void register() => _navigation.toRegister();
  void goBack() => _navigation.toHome();
  void loginWithUAE() => ErrorHandler.showInfo('UAE PASS');
}