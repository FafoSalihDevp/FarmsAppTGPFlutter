// import 'package:flutter/animation.dart';

import 'package:flutter/material.dart';

// ----------- colors ----------
const kMainColor = Color(0xff69A03A);
const Color kWarning = Color.fromARGB(255, 155, 0, 0);
const Color kGary = Color.fromARGB(255, 219, 216, 216);
const Color kSecondaryColor = Color(0xff78787c);
const Color kTextFieldBackground = Color(0xffF5F5F5);
const Color kTextColor = Colors.black;
const Color kGroceryPrimary = Color(0xFF10B981); 
const Color kGroceryBackground = Color(0xFFF8FAFC);
// const Color kGroceryTextGrey = Color(0xFF78787c);

// ----------- family font----------
const String kFontFamily = 'Poppins';

// ----------- texts ----------
TextStyle kHeadingStyle = const TextStyle(
  fontFamily: kFontFamily,
  fontSize: 32,
  fontWeight: FontWeight.bold,
  color: kMainColor,
);

TextStyle kSubHeadingStyle = const TextStyle(
  fontFamily: kFontFamily,
  fontSize: 18,
  color: kSecondaryColor,
);

TextStyle kButtonTextStyle = const TextStyle(
  fontFamily: kFontFamily,
  fontSize: 14,
  fontWeight: FontWeight.w500,
  color: Colors.white,
);
