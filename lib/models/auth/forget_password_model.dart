class ForgetPasswordModel {
  String username;

  ForgetPasswordModel({this.username = ''});

  bool get isValid => username.isNotEmpty;

  void reset() => username = '';
}