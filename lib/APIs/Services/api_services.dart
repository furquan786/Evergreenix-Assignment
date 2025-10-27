import 'package:ever_login/APIs/Endpoints/endpoints.dart';
import 'package:ever_login/APIs/Interface/api_interface.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiServices extends ApiInterface {
  dynamic returnResponse(http.Response response) {
    print("RESPONSE " + response.body + response.statusCode.toString());
    print("Response status code: ${response.statusCode}");
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;

      case 400:
        throw "Post Not Found";
      case 401:
        // logout();
        throw "Unauthorized user";
      // case 403:
      //     throw UnauthorisedException(response.body.toString());
      case 404:
        throw "Not Found";
      // case 500:
      default:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      //throw FetchDataException(
      //  'Error occured while communication with server' +
      //    ' with status code : ${response.statusCode}');
    }
  }

  @override
  Future<dynamic> signUp(var data) async {
    var client = http.Client();
    dynamic responseJson;
    final res = await client.post(
      (Uri.parse(ApiInterface.baseURL + Endpoints.signUp)),
      body: data,
      headers: {
        'Content-Type': 'application/json', // ✅ change to JSON
        'AuthKey': 'test', // ✅ required header key
      },
    );
    responseJson = returnResponse(res);
    return responseJson;
  }

  @override
  Future<dynamic> signIn(var data) async {
    // Implementation for sign in API call
    var client = http.Client();
    dynamic responseJson;
    final res = await client.post(
      (Uri.parse(ApiInterface.baseURL + Endpoints.signIn)),
      body: data,
      headers: {
        'Content-Type': 'application/json', // ✅ change to JSON
        'AuthKey': 'test', // ✅ required header key
      },
    );
    responseJson = returnResponse(res);
    return responseJson;
  }
}
