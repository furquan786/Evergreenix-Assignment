import 'package:ever_login/ViewModels/HomeVm/homeVM.dart';
import 'package:ever_login/ViewModels/LoginVM/loginVM.dart';
import 'package:ever_login/ViewModels/SignUpVM/signUpVM.dart';
import 'package:ever_login/ViewModels/SplashVM/splashVM.dart';
import 'package:get/get.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LoginVM());
  }
}

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupVM>(() => SignupVM());
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeVM>(() => HomeVM());
  }
}
