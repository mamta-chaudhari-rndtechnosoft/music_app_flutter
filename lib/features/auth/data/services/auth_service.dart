import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_constants.dart';
import '../models/login_response_model.dart';

class AuthService {
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await DioClient.dio.post(
      ApiConstants.login,
      data: {
        "email": email,
        "password": password,
        "type": "Normal",
      },
    );

    return LoginResponseModel.fromJson(response.data);
  }
}
