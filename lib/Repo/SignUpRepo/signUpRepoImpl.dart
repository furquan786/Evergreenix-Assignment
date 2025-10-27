import 'package:ever_login/APIs/Services/api_services.dart';
import 'package:ever_login/Models/AuthResponse/authResponse.dart';
import 'package:ever_login/Repo/SignUpRepo/signUpRepo.dart';

class SignUpRepoImpl extends SignUpRepo {
  final ApiServices apiServices = ApiServices();

  @override
  Future<AuthResponse> signUp(var data) async {
    dynamic response = await apiServices.signUp(data);
    final jsonData = AuthResponse.fromJson(response);
    return jsonData;
  }
}
