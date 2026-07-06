class Validators {
  static bool isNotEmpty(String value) => value.trim().isNotEmpty;

  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  static bool passwordsMatch(String password, String confirmPassword) {
    return password == confirmPassword;
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }
}