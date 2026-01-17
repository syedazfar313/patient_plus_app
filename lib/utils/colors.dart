import 'package:flutter/material.dart';

// App ke saare colors ek jagah define kiye hain
class AppColors {
  // Primary background gradient colors
  static const Color primaryBlue = Color(0xFF819ee5);
  static const Color secondaryBlue = Color(0xFF5774ba);
  
  // Text and UI colors from design
  static const Color lightGray = Color(0xFFd0ced0);
  static const Color mediumBlue = Color(0xFF819ee5);
  static const Color darkBlue = Color(0xFF5774ba);
  static const Color navyBlue = Color(0xFF39559e);
  static const Color buttonRed = Color(0xFFe1395f);
  
  // Additional colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  
  // Background gradient
  static LinearGradient get backgroundGradient => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryBlue, secondaryBlue],
  );
}