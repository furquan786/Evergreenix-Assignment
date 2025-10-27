import 'package:ever_login/Resources/Images/images.dart';
import 'package:ever_login/ViewModels/SplashVM/splashVM.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      builder: (controller) {
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromRGBO(251, 222, 224, 1),
                  Color.fromRGBO(221, 219, 240, 1),
                  Color.fromRGBO(223, 236, 246, 1),
                ], // top to bottom
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Center(
              child: Image.asset(
                AppImages.splashLogo, // put your logo here
                width: 120,
                height: 120,
              ),
            ),
          ),
        );
      },
    );
  }
}
