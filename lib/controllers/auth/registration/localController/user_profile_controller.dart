import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sdtps_2f/core/utils/error_handler.dart';
import 'package:sdtps_2f/core/utils/validators.dart';
import 'package:sdtps_2f/models/auth/registraion/localModel/user_profile_model.dart';
import 'package:sdtps_2f/repositories/register_repository.dart';
import 'package:sdtps_2f/services/navigation_service.dart';

class UserProfileController extends GetxController {
  final UserProfileModel model = UserProfileModel();
  final RegisterRepository _repository = RegisterRepository();
  final NavigationService _navigation = NavigationService();

  var isLoading = false.obs;
  var isStepComplete = false.obs;
  var passwordError = ''.obs;
  var emailError = ''.obs;
  var confirmPasswordError = ''.obs;
  var selectedImage = Rxn<XFile>();

  void updateUsername(String value) => model.username = value;

  void updatePassword(String value) {
    model.password = value;
    if (value.isNotEmpty && !Validators.isValidPassword(value)) {
      passwordError.value = 'Password must be at least 6 characters';
    } else {
      passwordError.value = '';
    }
    _checkConfirmPassword();
  }

  void updateConfirmPassword(String value) {
    model.confirmpassword = value;
    _checkConfirmPassword();
  }

  void _checkConfirmPassword() {
    if (model.confirmpassword.isNotEmpty && model.password != model.confirmpassword) {
      confirmPasswordError.value = 'Passwords do not match';
    } else {
      confirmPasswordError.value = '';
    }
  }

  void updateEmail(String value) {
    model.email = value;
    if (value.isNotEmpty && !Validators.isValidEmail(value)) {
      emailError.value = 'Enter a valid email address';
    } else {
      emailError.value = '';
    }
  }

  Future<void> pickImage() async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        selectedImage.value = image;
        ErrorHandler.showSuccess('Photo selected!');
      }
    } catch (e) {
      ErrorHandler.showError('Failed to pick image');
    }
  }

  bool get isValid => model.isValid;

  Future<void> validateAndRegister() async {
    passwordError.value = '';
    emailError.value = '';
    confirmPasswordError.value = '';

    if (model.password.isNotEmpty && !Validators.isValidPassword(model.password)) {
      passwordError.value = 'Password must be at least 6 characters';
    }

    if (model.email.isNotEmpty && !Validators.isValidEmail(model.email)) {
      emailError.value = 'Enter a valid email address';
    }

    if (model.confirmpassword.isNotEmpty && model.password != model.confirmpassword) {
      confirmPasswordError.value = 'Passwords do not match';
    }

    if (!isValid) {
      ErrorHandler.showError('Please fill all required fields (*):\n${model.getMissingFields()}');
      return;
    }

    isLoading.value = true;
    try {
      await _repository.registerUser(model);
      isStepComplete.value = true;
      _navigation.toOtherInfo();
    } catch (e) {
      ErrorHandler.showError('Registration failed. Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  void goBack() => _navigation.goBack();
  void resetForm() {
    model.reset();
    isStepComplete.value = false;
    passwordError.value = '';
    emailError.value = '';
    confirmPasswordError.value = '';
    selectedImage.value = null;
  }
}