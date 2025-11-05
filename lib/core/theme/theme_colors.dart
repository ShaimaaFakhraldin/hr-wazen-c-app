import 'package:flutter/material.dart';

class ThemeColors {
  // Light Theme - Primary Colors
  static const primary = Color(0xFF2DD4BF);
  static const primaryLight = Color(0xA82DD4BF);
  static const primarySemiDark = Color(0xFF0F75CE);
  static const borderColor = Color(0xFFF1ECEC);
  static const primaryDark = Color(0xFF07375B);
  static const primaryContainer = Color(0xFFE3F2FD);

  // Light Theme - Secondary Colors
  static const secondary = Color(0xFFED7E39);
  static const secondaryContainer = Color(0xFFFBE4D6);

  // Light Theme - Surface & Background
  static const surface = Color(0xFFFFFFFF);

  // Light Theme - On Colors
  static const onPrimary = Color(0xFFFFFFFF);
  static const onSecondary = Color(0xFFFFFFFF);
  static const onSurface = Color(0xFF333333);
  static const onBackground = Color(0xFF333333);

  // Light Theme - Error Colors
  static const error = Color(0xFFD32F2F);
  static const onError = Color(0xFFFFFFFF);
  static const errorColor = Color(0xFFE44E35);
  static const errorToastColor = Color(0xFFFFF0EB);
  static const errorToastTextColor = Color(0xFFCC412B);

  // Light Theme - Neutral Colors
  static const neutral900 = Color(0xFF181B20);
  static const neutral700 = Color(0xFF6D8195);
  static const neutral400 = Color(0xFFCCD4DF);
  static const neutral300 = Color(0xFFEBEEF2);
  static const neutral200 = Color(0xFFF5F7F9);

  // Dark Theme - Main Colors
  static const darkBackground = Color(0xFF141218);
  static const darkSurface = Color(0xFF1A1A1B);
  static const darkPrimary = Color(0xFF00AA94);
  static const darkSecondary = Color(0xFF42D8C4);

  // Dark Theme - On Colors
  static const darkOnPrimary = Color(0xFF000000);
  static const darkOnSecondary = Color(0xFF000000);
  static const darkOnSurface = Color(0xFFE0E0E0);
  static const darkOnBackground = Color(0xFFE0E0E0);

  // Dark Theme - Neutral Colors
  static const darkNeutral700 = Color(0xFF9AA5B1);
  static const darkNeutral400 = Color(0xFF4B5563);
  static const darkNeutral300 = Color(0xFF374151);
  static const darkNeutral200 = Color(0xFF1F2937);

  // Toast Colors
  static const toastBackground = Color(0xFFFFFFFF);
  static const toastIconColor = Color(0xFFCC842A);
  static const successToastColor = Color(0xFFEDF7F1);
  static const approveBTColor = Color(0xFF14B876);
  static const rejectBTColor = Color(0xFFD44249);
  static const successColor = Color(0xFF43A047);
  static const warringToastColor = Color(0xFFFEF5E3);
  static const warringToastIconColor = Color(0xFFFFB429);
  static const infoToastColor = Color(0xFFD0E4FC);
  static const infoToastIconColor = Color(0xFF0F75CE);

  // Form Field Colors
  static const boxBorderGray2 = Color(0xFFDEDDDD);
  static const focusedBorderColor = Color(0xFF4A5463);
  static const hintGray = Color(0xFF828181);
  static const disEnableGray = Color(0xFFF5F7F9);
  static const hintTextGray = Color(0xff838383);

  // Additional Colors
  static const grey = Color(0xFF667085);
  static const lightComplementary = Color(0xFFf78f1e);
  static const primaryTextDark = Color(0xFF14181b);
  static const primaryTextLight = Color(0xFFFFFFFF);
  static const ghostWhite = Color(0xFFF9F8FD);
  static const rainbow = Color(0xFF163B6E);
  static const chineseBronze = Color(0xFFCC842A);
  static const shadowBlue = Color(0xFF7e8da6);

  // colors in chart

  static const chartOrange = Color(0xFFFFBF1A);
  static const chartRed =Color(0xffF77677);
  static const chartPositive =Color(0xff14B8A6);
  static const chartNegative =Color(0xffFE6464);
  static const multiDropDownColor = Color(0xffECEDF0);

  // Gradients
  static const gradient = RadialGradient(
    center: Alignment.bottomLeft,
    radius: 10,
    colors: [primaryLight, primarySemiDark, primaryDark],
    stops: [0, 0.4, 1],
  );

  static const darkGradient = RadialGradient(
    center: Alignment.bottomLeft,
    radius: 10,
    colors: [primary, primarySemiDark],
    stops: [0, 0.12],
  );

  static const gradientSecondary = RadialGradient(
    center: Alignment.bottomLeft,
    radius: 10,
    colors: [secondaryContainer, secondary],
    stops: [0, 0.12],
  );
}
