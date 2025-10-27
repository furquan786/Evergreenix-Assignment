import 'dart:async';

import 'package:ever_login/Repo/SignUpRepo/signUpRepoImpl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SignupVM extends GetxController {
  final singupRepoImpl = SignUpRepoImpl();
  // Text Controllers
  final TextEditingController emailCtr = TextEditingController();
  final TextEditingController passCtr = TextEditingController();
  final TextEditingController cnfrmpassCtr = TextEditingController();
  TextEditingController fnamectrl = TextEditingController();
  TextEditingController phoneNo = TextEditingController();

  String? fname = "";
  String? phoneNum = "";

  // Error States
  bool isEmailEmpty = false;
  bool isPassEmpty = false;
  bool isConfirmPassError = false;
  bool showfnameErr = false;
  bool showphoneErr = false;

  // Error Messages
  String emailErrorMsg = "Valid email address is required.";
  String passErrorMsg = "Password is required.";
  String confirmPassErrorMsg = "Confirm password is not match.";
  String? fnameErorMsg = "User name should not be empty";
  String phoneNoErrorMsg = "Phone number should not be empty";

  // UI State
  bool isLoading = false;
  bool showOTPField = false;
  bool otpVerified = false;
  bool showResetPassField = false;

  validateFields() {
    showfnameErr = false;
    showphoneErr = false;
    var isValid = true;

    if (fnamectrl.text.trim().isEmpty) {
      fnameErorMsg = "User name should not be empty";
      showfnameErr = true;
      isValid = false;
    }

    if (fnamectrl.text.trim().isNotEmpty && fnamectrl.text.trim().length > 50) {
      fnameErorMsg = "User name should not be more than 50 characters";
      showfnameErr = true;
      isValid = false;
    }

    final email = emailCtr.text.trim();

    if (email.isEmpty) {
      isEmailEmpty = true;
      emailErrorMsg = "Email is required.";
      update();
      return false;
    }

    if (!GetUtils.isEmail(email)) {
      isEmailEmpty = true;
      emailErrorMsg = "Enter a valid email address.";
      update();
      return false;
    }

    if (phoneNo.text.trim().isEmpty) {
      showphoneErr = true;
      phoneNoErrorMsg = "Phone number is required.";
      update();
      return false;
    }

    if (phoneNo.text.trim().length < 10 || phoneNo.text.trim().length > 15) {
      showphoneErr = true;
      phoneNoErrorMsg = "Enter valid phone number.";
      update();
      return false;
    }
    if (!isValid) {
      update();
      return false;
    } else {
      fname = fnamectrl.text.trim();
      return true;
    }
  }

  // =================== ACTIONS =================== //

  handleSignup() async {
    isLoading = true;
    update();

    try {
      var data = {
        "name": fnamectrl.text.trim(),
        "emailAddress": emailCtr.text.trim(),
        "password": passCtr.text.trim(),
        "phoneNumber": phoneNo.text.trim(),
      };

      print("##### Signup Data: $data");

      singupRepoImpl
          .signUp(data)
          .then((res) {
            print("###### Signup Response: ${res.authToken}");
            if (res.authToken.isNotEmpty) {
              isLoading = false;
              update();
              Get.snackbar("Success", "Signup successful. Please login.");
              Get.back();
            } else {
              isLoading = false;
              Get.snackbar("Failed", "Something went wrong");
              isPassEmpty = true;
              update();
            }
          })
          .onError((error, stackTrace) {
            isLoading = false;
            Get.snackbar("Failed", "An error occurred. Please try again.");
            isPassEmpty = true;
            update();
          });
    } catch (e) {
      isLoading = false;
      Get.snackbar("Failed", "An error occurred. Please try again.");
      isPassEmpty = true;
      update();
    }
  }

  @override
  void onInit() {
    super.onInit();
  }

  // ========== Clean-up on dispose ==========
  @override
  void onClose() {
    emailCtr.dispose();
    passCtr.dispose();
    cnfrmpassCtr.dispose();
    fnamectrl.dispose();
    phoneNo.dispose();
    super.onClose();
  }
}
