import 'package:sdtps_2f/models/auth/login_model.dart';
import 'package:sdtps_2f/services/api_service.dart';

class AuthRepository {
  final ApiService _api = ApiService();

  Future<bool> login(LoginModel model) async {
    try {
      final response = await _api.post(
        '/auth/login',
        data: {
          'username': model.username,
          'password': model.password,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      rethrow;
    }
  }
}