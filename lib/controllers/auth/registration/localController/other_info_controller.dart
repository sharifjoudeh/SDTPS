import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sdtps_2f/core/utils/error_handler.dart';
import 'package:sdtps_2f/models/auth/registraion/localModel/other_info_model.dart';
import 'package:sdtps_2f/repositories/register_repository.dart';
import 'package:sdtps_2f/services/navigation_service.dart';

class OtherInfoController extends GetxController {
  final OtherInfoModel model = OtherInfoModel();
  final RegisterRepository _repository = RegisterRepository();
  final NavigationService _navigation = NavigationService();

  var isLoading = false.obs;
  var isStepComplete = false.obs;
  var selectedImage = Rxn<XFile>();

  void updatefirstname(String value) => model.firstname.value = value;
  void updatefathername(String value) => model.fathername.value = value;
  void updateidnumber(String value) => model.idnumber.value = value;
  void updategender(String value) => model.gender.value = value;
  void updatecountry(String value) => model.country.value = value;
  void updateidType(String value) => model.idType.value = value;

  Future<void> pickImage() async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        selectedImage.value = image;
        ErrorHandler.showSuccess('ID Photo selected!');
      }
    } catch (e) {
      ErrorHandler.showError('Failed to pick image');
    }
  }

  bool get isValid => model.isValid;

  Future<void> validateAndRegister() async {
    if (!isValid) {
      ErrorHandler.showError('Please fill all required fields (*):\n${model.getMissingFields()}');
      return;
    }

    isLoading.value = true;
    try {
      await _repository.registerOtherInfo(model);
      isStepComplete.value = true;
      _navigation.toVerifyCode();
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
    selectedImage.value = null;
  }
}