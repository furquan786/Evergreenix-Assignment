import 'dart:ui';

import 'package:ever_login/Resources/AppStrings/strings.dart';
import 'package:ever_login/Resources/Colors/colors.dart';
import 'package:ever_login/Resources/Images/images.dart';
import 'package:ever_login/Resources/styles/font_style.dart';
import 'package:ever_login/Utils/customTextField.dart';
import 'package:ever_login/Utils/custonPasswordTextField.dart';
import 'package:ever_login/Utils/error_build.dart';
import 'package:ever_login/Utils/validator.dart';
import 'package:ever_login/ViewModels/LoginVM/loginVM.dart';
import 'package:ever_login/Views/SignUpView/signUpView.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class LoginView extends StatelessWidget {
  LoginView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(194, 158, 142, 1),
      body: GetBuilder<LoginVM>(
        builder: (controller) {
          return Stack(
            children: [
              // Background image
              Container(
                width: double.infinity,
                height: double.infinity,
                margin: EdgeInsets.only(bottom: 180),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImages.authBG),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              // Glassy frosted container
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.only(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    top: 80,
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(36),
                      topRight: Radius.circular(36),
                    ),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 25.0, sigmaY: 25.0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(233, 232, 183, 0.51),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(36),
                            topRight: Radius.circular(36),
                          ),
                          // border: Border.all(
                          //   color: Colors.white.withOpacity(0.4),
                          //   width: 1.5,
                          // ),
                          // Adding a subtle gradient for depth
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color.fromRGBO(194, 158, 142, 1),
                              Color.fromRGBO(233, 232, 183, 1),
                              Color.fromRGBO(194, 158, 142, 1),
                            ],
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Log in',
                                style: inter500.copyWith(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 18),
                              CustomTextField(
                                headerText: '',
                                hintText: 'Enter your Email',
                                controller: controller.emailCtr,
                                isOptional: false,
                                onChanged: (text) {
                                  if (text.trim().isNotEmpty) {
                                    controller.emailErrorMsg =
                                        "Valid email address is required.";
                                    controller.isEmailEmpty = false;
                                    controller.update();
                                  }
                                  if (text.trim().isNotEmpty &&
                                      !Validator.validateEmail(text.trim())) {
                                    controller.emailErrorMsg =
                                        "Valid email address is required.";
                                    controller.isEmailEmpty = true;
                                    controller.update();
                                  } else {
                                    controller.isEmailEmpty = false;
                                    controller.update();
                                  }
                                },
                                isLeft: true,
                                padding: const EdgeInsets.only(
                                  top: 12,
                                  bottom: 5,
                                  left: 3,
                                ),
                              ),
                              ErrorNSpacer(
                                controller.isEmailEmpty,
                                controller.emailErrorMsg,
                                height: 10,
                                padding: EdgeInsets.only(
                                  left: 0,
                                  top: 10,
                                  bottom: 10,
                                ),
                              ),
                              CustomPasswordTextField(
                                controller.passCtr,
                                AppStrings.password,
                                icon: Icon(Icons.lock, color: AppColors.black),
                                onChanged: (text) {
                                  if (text.trim().isNotEmpty) {
                                    controller.passErrorMsg =
                                        "Password is required.";
                                    controller.isPassEmpty = false;
                                    controller.update();
                                  }
                                },
                              ),
                              ErrorNSpacer(
                                controller.isPassEmpty,
                                controller.passErrorMsg,
                                height: 10,
                                padding: EdgeInsets.only(
                                  left: 0,
                                  top: 10,
                                  bottom: 10,
                                ),
                              ),
                              const SizedBox(height: 15),

                              Center(
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: controller.isloading
                                        ? () {}
                                        : () {
                                            //logic to handle login
                                            controller.validate();
                                          },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(28),
                                      ),
                                      elevation: 8,
                                      shadowColor: Colors.black.withOpacity(
                                        0.18,
                                      ),
                                      disabledBackgroundColor: Colors.black,
                                    ),
                                    child: controller.isloading
                                        ? const SizedBox(
                                            width: 28,
                                            height: 28,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                    Colors.white,
                                                  ),
                                              strokeWidth: 3,
                                            ),
                                          )
                                        : const Text(
                                            'Log in',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 25),
                              Center(
                                child: RichText(
                                  text: TextSpan(
                                    text: 'Don\'t have an account? ',
                                    style: interHintText.copyWith(
                                      color: Color.fromRGBO(71, 84, 103, 1),
                                      fontSize: 12,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'Sign up',
                                        style: inter500.copyWith(
                                          color: Color.fromRGBO(30, 92, 92, 1),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Get.to(SignUpView1());
                                          },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
