import 'package:ever_login/Resources/Colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CustomPasswordTextField extends StatelessWidget {
  CustomPasswordTextField(
    this.controller,
    this.hintText, {
    Key? key,
    this.borderRadius = 10,
    this.icon,
    this.height = 50,
    this.margin = const EdgeInsets.symmetric(horizontal: 15),
    this.enabled = true,
    this.showIcon = true,
    this.width,
    this.onChanged,
    this.headerText,
    this.keyboardType = TextInputType.text,
  });

  final TextEditingController? controller;
  final String? hintText;
  final Icon? icon;
  final double borderRadius;
  double height;
  double? width;

  final EdgeInsets? margin;
  final bool enabled;
  Function(String)? onChanged;
  final bool showIcon;
  final String? headerText;
  final ctr = Get.put(CustomPasswordVM());
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomPasswordVM>(
      builder: (ctrl) {
        return Container(
          padding: const EdgeInsets.only(top: 12, bottom: 5, left: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Color.fromRGBO(0, 0, 0, 0.3), width: 1),
            ),
          ),
          child: TextField(
            onChanged: onChanged!,
            controller: controller,
            enabled: enabled,
            textAlign: TextAlign.left,
            style: const TextStyle(fontSize: 16, color: Colors.black),
            decoration: InputDecoration(
              isDense: true,
              border: InputBorder.none,
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey.shade700, fontSize: 15),
              suffixIcon: showIcon
                  ? InkWell(
                      onTap: ctrl.togglePassword,
                      child: ctrl.isPassVisible
                          ? const Icon(Icons.visibility, color: AppColors.black)
                          : const Icon(
                              Icons.visibility_off,
                              color: AppColors.black,
                            ),
                    )
                  : null,
              contentPadding: EdgeInsets.only(top: 20),
            ),
            keyboardType: keyboardType,
            obscureText: !showIcon
                ? true
                : ctrl.isPassVisible
                ? false
                : true,
          ),
        );
      },
    );
  }
}

class CustomPasswordVM extends GetxController {
  bool isPassVisible = false;

  void togglePassword() {
    isPassVisible = !isPassVisible;
    update();
  }
}
