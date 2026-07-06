import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sdtps_2f/core/utils/error_handler.dart';
import 'package:sdtps_2f/models/auth/forget_password_model.dart';
import 'package:sdtps_2f/services/navigation_service.dart';

class ForgetPasswordController extends GetxController {
  final ForgetPasswordModel model = ForgetPasswordModel();
  final NavigationService _navigation = NavigationService();

  var isLoading = false.obs;

  void updateUsername(String value) => model.username = value;

  void _showLoadingOverlay(bool show) {
    if (show) {
      Get.dialog(
        const Center(
          child: CircularProgressIndicator(color: Colors.teal),
        ),
        barrierDismissible: false,
      );
    } else {
      Get.back();
    }
  }

  Future<void> resetPassword() async {
    if (model.username.isEmpty) {
      ErrorHandler.showError('Enter your username');
      return;
    }

    isLoading.value = true;
    _showLoadingOverlay(true);

    try {
      await Future.delayed(const Duration(seconds: 2));
      _showLoadingOverlay(false);
      isLoading.value = false;
      ErrorHandler.showSuccess('Password reset link sent to your email');
      _navigation.goBack();
    } catch (e) {
      _showLoadingOverlay(false);
      isLoading.value = false;
      ErrorHandler.showError('Something went wrong. Please try again.');
    }
  }

  void goBack() => _navigation.goBack();
}