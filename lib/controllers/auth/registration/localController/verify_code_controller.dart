import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/models/auth/registraion/localModel/verify_code_model.dart';
import 'package:sdtps_2f/repositories/register_repository.dart';
import 'package:sdtps_2f/services/navigation_service.dart';

class VerifyCodeController extends GetxController {
  final VerifyCodeModel model = VerifyCodeModel();
  final RegisterRepository _repository = RegisterRepository();
  final NavigationService _navigation = NavigationService();

  var isLoading = false.obs;
  var isStepComplete = false.obs;

  void updateCode(String value) => model.code = value;

  bool get isValid => model.isValid;

  Future<void> verifyCode() async {
    if (!isValid) {
      _showError('Enter the verification code');
      return;
    }

    isLoading.value = true;
    try {
      await _repository.verifyCode(model);
      isStepComplete.value = true;
      _showSuccess('Registration Successful!');
      await Future.delayed(const Duration(seconds: 2));
      _navigation.toLogin();
    } catch (e) {
      _showError('Verification failed. Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  void _showError(String message) {
    Get.snackbar(
      'Alert',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 1),
      margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 350),
    );
  }

  void _showSuccess(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 350),
    );
  }

  void goBack() => _navigation.goBack();
  void resetForm() {
    model.reset();
    isStepComplete.value = false;
  }
}