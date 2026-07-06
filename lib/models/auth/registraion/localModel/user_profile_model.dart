import 'package:sdtps_2f/core/utils/validators.dart';

class UserProfileModel {
  String username;
  String password;
  String confirmpassword;
  String email;

  UserProfileModel({
    this.username = '',
    this.password = '',
    this.confirmpassword = '',
    this.email = '',
  });

  bool get isValid {
    return Validators.isNotEmpty(username) &&
        Validators.isNotEmpty(password) &&
        Validators.isNotEmpty(confirmpassword) &&
        Validators.isValidEmail(email) &&
        Validators.isValidPassword(password) &&
        password == confirmpassword;
  }

  String getMissingFields() {
    String missing = '';
    if (!Validators.isNotEmpty(username)) missing += '• Username\n';
    if (!Validators.isNotEmpty(password) || !Validators.isValidPassword(password)) missing += '• Password (min 6 characters)\n';
    if (!Validators.isNotEmpty(confirmpassword)) missing += '• Confirm Password\n';
    if (password != confirmpassword) missing += '• Passwords do not match\n'; // <-- CHANGED: Added
    if (!Validators.isValidEmail(email)) missing += '• Valid Email required\n';
    return missing;
  }

  void reset() {
    username = '';
    password = '';
    confirmpassword = '';
    email = '';
  }
}