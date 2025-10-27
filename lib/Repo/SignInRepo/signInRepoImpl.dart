import 'package:ever_login/APIs/Services/api_services.dart';
import 'package:ever_login/Models/AuthResponse/authResponse.dart';
import 'package:ever_login/Repo/SignInRepo/signInRepo.dart';

class SignInRepoImpl extends SignInRepo {
  final ApiServices apiServices = ApiServices();

  @override
  Future<AuthResponse> signIn(var data) async {
    dynamic response = await apiServices.signIn(data);
    final jsonData = AuthResponse.fromJson(response);
    return jsonData;
  }
}
