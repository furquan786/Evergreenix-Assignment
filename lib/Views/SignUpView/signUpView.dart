import 'dart:ui';

import 'package:ever_login/Resources/Images/images.dart';
import 'package:ever_login/Resources/Routes/routes.dart';
import 'package:ever_login/Resources/styles/font_style.dart';
import 'package:ever_login/Utils/customTextField.dart';
import 'package:ever_login/Utils/error_build.dart';
import 'package:ever_login/ViewModels/SignUpVM/signUpVM.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpView1 extends StatelessWidget {
  const SignUpView1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(194, 158, 142, 1),
      body: GetBuilder<SignupVM>(
        init: SignupVM(),
        builder: (controller) {
          return Stack(
            children: [
              // Background image
              Container(
                width: double.infinity,
                height: double.infinity,
                margin: EdgeInsets.only(bottom: 90),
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
                      filter: ImageFilter.blur(sigmaX: 35.0, sigmaY: 35.0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 32,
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
                            ],
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sign up',
                                style: inter500.copyWith(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 18),
                              CustomTextField(
                                headerText: '',
                                hintText: 'Enter your full name',
                                controller: controller.fnamectrl,
                                isOptional: false,
                                onChanged: (text) {
                                  if (text.trim().isNotEmpty) {
                                    if (controller.fnamectrl.text
                                            .trim()
                                            .length >
                                        50) {
                                      controller.fnameErorMsg =
                                          'Username should not be more than 50 characters';
                                      controller.showfnameErr = true;
                                    }
                                    controller.fname = text;
                                    controller.showfnameErr = false;
                                  } else {
                                    controller.showfnameErr = true;
                                  }
                                  controller.update();
                                },
                                isLeft: true,
                              ),
                              ErrorNSpacer(
                                controller.showfnameErr,
                                controller.fnameErorMsg ?? '',
                                height: 10,
                                padding: EdgeInsets.only(
                                  left: 0,
                                  top: 10,
                                  bottom: 10,
                                ),
                              ),
                              CustomTextField(
                                headerText: '',
                                hintText: 'Enter your email ',
                                controller: controller.emailCtr,
                                isOptional: false,
                                onChanged: (text) {
                                  controller.isEmailEmpty = false;
                                  controller.update();
                                },
                                isLeft: true,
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
                              CustomTextField(
                                headerText: '',
                                hintText: 'Enter your password',
                                controller: controller.passCtr,
                                isOptional: false,
                                onChanged: (text) {
                                  controller.isPassEmpty = false;
                                  controller.update();
                                },
                                isLeft: true,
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
                              CustomTextField(
                                headerText: '',
                                hintText: 'Confirm your password',
                                controller: controller.cnfrmpassCtr,
                                isOptional: false,
                                onChanged: (text) {
                                  if (controller.cnfrmpassCtr.text ==
                                      controller.passCtr.text) {
                                    controller.isConfirmPassError = false;
                                  } else {
                                    controller.isConfirmPassError = true;
                                  }
                                  controller.update();
                                },
                                isLeft: true,
                              ),
                              ErrorNSpacer(
                                controller.isConfirmPassError,
                                controller.confirmPassErrorMsg,
                                height: 10,
                                padding: EdgeInsets.only(
                                  left: 0,
                                  top: 10,
                                  bottom: 10,
                                ),
                              ),

                              CustomTextField(
                                headerText: '',
                                hintText: 'Enter your phone number',
                                controller: controller.phoneNo,
                                isOptional: false,
                                onChanged: (text) {
                                  controller.showphoneErr = false;
                                  controller.update();
                                },
                                isLeft: true,
                              ),
                              ErrorNSpacer(
                                controller.showphoneErr,
                                controller.phoneNoErrorMsg,
                                height: 10,
                                padding: EdgeInsets.only(
                                  left: 0,
                                  top: 10,
                                  bottom: 10,
                                ),
                              ),

                              const SizedBox(height: 24),
                              Center(
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: controller.isLoading
                                        ? null
                                        : () {
                                            if (controller.validateFields()) {
                                              controller.handleSignup();
                                            }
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
                                    child: controller.isLoading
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
                                            'Sign up',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              Center(
                                child: RichText(
                                  text: TextSpan(
                                    text: 'Already have an account? ',
                                    style: interHintText.copyWith(
                                      color: Color.fromRGBO(71, 84, 103, 1),
                                      fontSize: 12,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'Login',
                                        style: inter500.copyWith(
                                          color: Color.fromRGBO(30, 92, 92, 1),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Get.offNamed(AppRoutes.loginRoute);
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
