import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ErrorNSpacer extends StatelessWidget {
  ErrorNSpacer(
    this.isValid,
    this.erroMsg, {
    Key? key,
    this.height = 35.0,
    this.padding = const EdgeInsets.only(left: 20, top: 10, bottom: 10),
    this.errorColor = Colors.white,
  }) : super(key: key);
  bool isValid;
  String erroMsg = "";
  double height = 35.0;
  EdgeInsets padding = const EdgeInsets.only(left: 50, top: 10, bottom: 10);
  Color errorColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Container(
      //required
      //boolean, errorText,

      //optional
      //hieght of SB, padding
      child: !isValid
          ? SizedBox(height: height)
          : Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: padding,
                    child: Text(erroMsg, style: TextStyle(color: errorColor)),
                  ),
                ),
              ],
            ),
    );
  }
}
