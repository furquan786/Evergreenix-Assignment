import 'package:ever_login/Models/AuthResponse/authResponse.dart';

abstract class SignInRepo {
  Future<AuthResponse> signIn(var data);
}
