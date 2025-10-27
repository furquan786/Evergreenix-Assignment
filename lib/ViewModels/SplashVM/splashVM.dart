import 'package:ever_login/Resources/Routes/routes.dart';
import 'package:ever_login/Utils/shared_pref.dart';
import 'package:get/get.dart';
import 'dart:async';

class SplashController extends GetxController {
  init() async {
    var authToken = await SharedPref.getString(SharedPref.authToken);
    _startDelay(authToken);
  }

  @override
  void onInit() {
    super.onInit();
    init();
  }

  void _startDelay(authToken) {
    Timer(const Duration(seconds: 2), () {
      print("#####Splash screen finished $authToken");
      if (authToken != null && authToken.isNotEmpty) {
        Get.offAllNamed(AppRoutes.homeRoute); // change this to your next route
      } else {
        Get.offAllNamed(AppRoutes.loginRoute);
      } // change this to your next route
    });
  }
}
