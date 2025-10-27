abstract class ApiInterface {
  static const String baseURL = "http://demo.marinecareerlink.com/api/v1/";

  Future<dynamic> signUp(var data);
  Future<dynamic> signIn(var data);
}
