import 'package:ever_login/Models/AuthResponse/authResponse.dart';

abstract class SignUpRepo {
  Future<AuthResponse> signUp(var data);
}
