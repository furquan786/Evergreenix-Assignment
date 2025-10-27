import 'package:ever_login/Models/AuthResponse/authResponse.dart';
import 'package:ever_login/Repo/SignInRepo/signInRepoImpl.dart';
import 'package:ever_login/Resources/Routes/routes.dart';
import 'package:ever_login/Utils/shared_pref.dart';
import 'package:ever_login/Utils/validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginVM extends GetxController {
  final loginRepo = SignInRepoImpl();
  TextEditingController emailCtr = TextEditingController();
  TextEditingController passCtr = TextEditingController();
  bool isEmailEmpty = false;
  bool isPassEmpty = false;
  String emailErrorMsg = "Valid email address is required.";
  String passErrorMsg = "Password is required.";
  String? result1 = null, result2 = null, result3 = null;
  bool isloading = false;
  bool isRememberMe = false;

  void goToPage(page) {
    Get.offAllNamed(page);
  }

  toggleRememberMe() {
    isRememberMe = !isRememberMe;
    update();
  }

  validate() {
    isloading = true;
    bool isValid = true;
    if (emailCtr.text.trim().isEmpty) {
      emailErrorMsg = "Email address is required.";
      isEmailEmpty = true;
      isValid = false;
    }
    if (emailCtr.text.trim().isNotEmpty &&
        !Validator.validateEmail(emailCtr.text.trim())) {
      emailErrorMsg = "Valid email address is required.";
      isEmailEmpty = true;
      isValid = false;
    }
    if (passCtr.text.trim().isEmpty) {
      passErrorMsg = "Password is required.";
      isPassEmpty = true;
      isValid = false;
    }
    if (passCtr.text.trim().isNotEmpty && passCtr.text.trim().length < 6) {
      passErrorMsg = "Password can not be less than 6 digit";
      isPassEmpty = true;
      isValid = false;
    }

    if (isValid) {
      login();
    } else {
      isloading = false;
      update();
    }
    update();
  }

  login() async {
    isloading = true;
    update();

    try {
      var data = {"email": emailCtr.text, "password": passCtr.text};
      await loginRepo
          .signIn(data)
          .then((value) {
            print("######Login Response: ${value.authToken}");
            loginSuccess(value);
          })
          .onError((error, stackTrace) {
            isloading = false;
            if (error == "Not Found") {
              isloading = false;
              emailErrorMsg = "This email not exists.";
              isEmailEmpty = true;

              update();
            } else if (error == "Post Not Found") {
              isloading = false;
              passErrorMsg = "Wrong Password.";
              isPassEmpty = true;

              update();
            } else if (error == "Unauthorized user") {
              isloading = false;
              passErrorMsg = "Invalid email or password.";
              isPassEmpty = true;
              update();
            }
            debugPrint(error.toString());
          });
    } catch (e) {
      isloading = true;
      update();
      print("error in login $e");
    }
  }

  clearAllField() {
    emailCtr.clear();
    passCtr.clear();
    isEmailEmpty = false;
    isPassEmpty = false;
    emailErrorMsg = "Valid email address is required.";
    passErrorMsg = "Password is required.";
    update();
  }

  loginSuccess(AuthResponse res) async {
    print("Login Success${res}");
    isloading = false;
    if (res.authToken.isNotEmpty) {
      // if (isRememberMe) {
      //   //logic of save mail and password
      //   await SharedPref.setString(SharedPref.email, emailCtr.text);
      //   await SharedPref.setString(SharedPref.password, passCtr.text);
      //   print("Email and Password saved");
      // }
      print("######auth token ${res.authToken}");
      await SharedPref.setString(SharedPref.authToken, res.authToken);
      clearAllField();
      update();
      goToPage(AppRoutes.homeRoute);
    } else {
      isloading = false;
      passErrorMsg = "Invalid email or password.";
      isPassEmpty = true;
      update();
    }
  }

  oninit() async {
    // Check if email and password are saved in shared preferences
    // String? savedEmail = await SharedPref.getString(SharedPref.email);
    // String? savedPassword = await SharedPref.getString(SharedPref.password);
    // print("Saved Email: $savedEmail, Saved Password: $savedPassword");

    // if (savedEmail != null && savedPassword != null) {
    //   emailCtr.text = savedEmail;
    //   passCtr.text = savedPassword;
    //   update();
    // }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    oninit();
    super.onInit();
  }
}
