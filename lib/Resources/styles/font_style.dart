import 'package:ever_login/Resources/dimensions/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../colors/colors.dart';

final avenirRegular = TextStyle(
  fontFamily: 'Avenir LT Std',
  fontWeight: FontWeight.w400,
  fontSize: Dimensions.fontSizeSmall,
  letterSpacing: 0.20,
  height: 1,
  color: AppColors.blackHexColor,
);

final avenirMedium = TextStyle(
  fontFamily: 'Avenir',
  fontWeight: FontWeight.w500,
  fontSize: Dimensions.fontSizeLarge,
  letterSpacing: 0.20,
  height: 1.25,
  color: AppColors.blackHexColor,
);

final avenirBold = TextStyle(
  fontFamily: 'Avenir',
  fontWeight: FontWeight.w700,
  fontSize: Dimensions.fontSizeDefault,
  letterSpacing: 0.20,
);

final avenirBlack = TextStyle(
  fontFamily: 'Avenir',
  fontWeight: FontWeight.w900,
  fontSize: Dimensions.fontSizeDefault,
  letterSpacing: 0.20,
);

final inter500 = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: Color.fromRGBO(0, 0, 0, 0.75),
);

final interHintText = GoogleFonts.inter(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: Color.fromRGBO(102, 112, 133, 1),
);

final inter600 = GoogleFonts.inter(
  fontSize: 15,
  fontWeight: FontWeight.w600,
  color: Color.fromRGBO(0, 0, 0, 1),
);
