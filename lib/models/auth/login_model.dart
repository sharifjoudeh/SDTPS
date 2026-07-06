class LoginModel {
  String username;
  String password;

  LoginModel({this.username = '', this.password = ''});

  bool get isValid => username.isNotEmpty && password.isNotEmpty;

  void reset() {
    username = '';
    password = '';
  }

  LoginModel copyWith({String? username, String? password}) {
    return LoginModel(
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }
}