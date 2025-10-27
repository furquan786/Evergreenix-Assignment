import 'package:ever_login/Resources/styles/font_style.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String headerText;
  final String hintText;
  final TextEditingController controller;
  final bool readOnly;
  final bool isOptional;
  final VoidCallback? onTap;
  final Function(String)? onChanged;
  final bool isLeft;
  final EdgeInsets padding;

  const CustomTextField({
    super.key,
    required this.headerText,
    required this.hintText,
    required this.controller,
    this.readOnly = false,
    this.isOptional = true,
    this.onTap,
    this.onChanged,
    this.isLeft = false,
    this.padding = const EdgeInsets.only(top: 12, bottom: 5, left: 12),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color.fromRGBO(0, 0, 0, 0.3), width: 1),
        ),
      ),
      child: isLeft
          ? TextField(
              controller: controller,
              onTap: onTap,
              readOnly: readOnly || onTap != null,
              onChanged: onChanged,
              textAlign: TextAlign.left,
              style: const TextStyle(fontSize: 16, color: Colors.black),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: hintText,
                hintStyle: TextStyle(color: Colors.grey.shade700, fontSize: 15),
              ),
            )
          : Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    headerText,
                    style: inter500.copyWith(
                      fontSize: 14,
                      color: Color.fromRGBO(52, 64, 84, 1),
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: GestureDetector(
                    onTap: onTap,
                    child: TextField(
                      controller: controller,
                      onTap: onTap,
                      readOnly: readOnly || onTap != null,
                      onChanged: onChanged,
                      textAlign: isLeft ? TextAlign.left : TextAlign.right,
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: hintText,
                        hintStyle: inter500.copyWith(
                          color: Color.fromRGBO(102, 112, 133, 1),

                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
