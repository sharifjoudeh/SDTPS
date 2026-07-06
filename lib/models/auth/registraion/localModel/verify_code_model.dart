class VerifyCodeModel {
  String code;

  VerifyCodeModel({this.code = ''});

  bool get isValid => code.isNotEmpty;

  void reset() => code = '';
}