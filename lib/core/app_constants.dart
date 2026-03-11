import 'package:flutter/material.dart';

class AppLayout {
  // Container Max-Width: 1400px
  static const double maxContentWidth = 1400.0;

  // Horizontal Padding: clamp(1.5rem, 5vw, 5rem)
  // Logic: 24px base, 5% of width, max 80px
  static double horizontalPadding(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double value = width * 0.05;
    return value.clamp(24.0, 80.0); 
  }

  // Section Vertical Padding: clamp(4rem, 10vw, 8rem)
  static double verticalSectionPadding(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double value = width * 0.10;
    return value.clamp(64.0, 128.0);
  }

  // Heading Size: clamp(2.5rem, 6vw, 4.5rem)
  static double headingFontSize(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double value = width * 0.06;
    return value.clamp(40.0, 72.0);
  }
  
  // Responsive Body Text (Standard scaling)
  static double bodyFontSize(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return (width * 0.02).clamp(14.0, 18.0);
  }
}