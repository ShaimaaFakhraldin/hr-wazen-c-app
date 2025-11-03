import 'package:flutter/material.dart';

/// A collection of application-wide color constants.
/// Centralized and deduplicated for consistent theming.
class AppColors {
  AppColors._();

  // === Primary Colors ===
  static const Color lightPrimary = Color(0xFF2DD4BF);
  static const Color darkPrimary = Color(0xFF0069AA);
  static const Color lightSecondary = Color(0xFF00A0E4);
  static const Color darkSecondary = Color(0xFF00A0E4);
  static const Color accentColor = Color(0xFF0267B3);
  static const Color replyButtonHover = Color(0xFF0C7CD1);
  static const Color lightComplementary = Color(0xFFF78F1E);

  // === Text Colors ===
  static const Color primaryTextDark = Color(0xFF14181B);
  static const Color primaryTextLight = Color(0xFFFFFFFF);
  static const Color primaryText = Color(0xFFFFFFFF);
  static const Color lightMetal = Color(0xFF57636C);
  static const Color darkMetal = Color(0xFF95A1AC);
  static const Color textDarkGray = Color(0xFF212121);
  static const Color darkText = Color(0xFF202124);
  static const Color grayLabel = Color(0xFF6E6E6E);
  static const Color secondaryText = Color(0xFF6B7280);
  static const Color kDarkTextColor = Color(0xFF333333);
  static const Color kMediumTextColor = Color(0xFF666666);
  static const Color kLightTextColor = Color(0xFF999999);
  static const Color kRedTextColor = Color(0xFFE57373);
  static const Color textGrayColor = Color(0xff888888);

  // === Status / Feedback Colors ===
  static const Color successColor = Color(0xFF249689);
  static const Color errorColor = Color(0xFFFF5963);
  static const Color warningColor = Color(0xFFF9CF58);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color errorRed = Color(0xFFF44336);

  // === Shades / Variants ===
  static const Color successMedium = Color(0x99249689);
  static const Color successDark = Color(0x1A249689);
  static const Color errorMedium = Color(0x99FF5963);
  static const Color errorDark = Color(0x1AFF5963);
  static const Color warningMedium = Color(0x99F9CF58);
  static const Color warningDark = Color(0x1AF9CF58);
  static const Color shadowGray = Color(0x9B9B9B4D);

  // === Backgrounds / Surfaces ===
  static const Color textFieldColor = Color(0xFFFBFBFB);
  static const Color lightLavender = Color(0xFFE0E3E7);
  static const Color darkLavender = Color(0xFF262D34);
  static const Color grayBackground = Color(0xFFF5F5F5);
  static const Color screenBackground = Color(0xFFF8F9FA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color lightGreenBackground = Color(0xFFD6F4F1);
  static const Color kLightGreenBackgroundColor = Color(0xFFE0F2F1);
  static const Color sectionDivider = Color(0xFFE3F7F6);
  static const Color tabBarBackground = Color(0xFFFAFAFA);

  // === Borders / Dividers / Shadows ===
  static const Color borderContainer = Color(0xFFF1ECEC);
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color dividerColor = Color(0xFFE5E7EB);
  static const Color kDividerColor = Color(0xFFEEEEEE);
  static const Color boxBorderGray2 = Color(0xFFEFEFEF);
  static const Color sectionShadow = Color(0x1A000000);
  static const BoxShadow cardShadow = BoxShadow(
    color: Color(0x1A000000),
    blurRadius: 4,
    offset: Offset(0, 2),
  );

  // === Neutral Colors ===
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;
  static const Color scrimColor = Color(0x7F1D2428);

  // === Icons & UI elements ===
  static const Color kIconColor = Color(0xFF757575);
  static const Color kAttachmentIconColor = Color(0xFF42A5F5);
  static const Color kDownloadIconColor = Color(0xFF26A69A);
  static const Color kEditIconColor = Color(0xFF4CAF50);
  static const Color kDeleteIconColor = Color(0xFFF44336);
  static const Color permissionIcon = Color(0xFF484C52);
  static const Color kSendButtonColor = Color(0xFF26A69A);

  // === Text Field / Form ===
  static const Color hintGray = Color(0xFF828181);
  static const Color kInputHintColor = Color(0xFFBDBDBD);
  static const Color error = Color(0xFFEB5A5A);
  static const Color grayTextTitle = Color(0xFFB5B5B5);
  static const Color hide = Color(0x00000000);

  // === Misc / UI ===
  static const Color indicatorColor = Color(0xFF939393);
  static const Color imgContainerColor = Color(0xFFECF7F6);
  static const Color filesBoxShadowColor = Color(0x269B9B9B);
  static const Color blueSquare = Color(0xFF03A5C5);
  static const Color permissionFont = Color(0xFF666666);
  static const Color titleEventsColor = Color(0xFF15141F);
  static const Color descEventsColor = Color(0xFF000000);
  static const Color titleReqTypeColor = Color(0xFF9A999D);

  // === Accent / Flag Colors ===
  static const Color redFlag = Color(0xFFFD4F5A);
  static const Color yellowFlag = Color(0xFFFEC22D);

  // === Theme palette extras ===
  static const Color ghostWhite = Color(0xFFF9F8FD);
  static const Color steelBlue = Color(0xFF357AA9);
  static const Color chineseBronze = Color(0xFFCC842A);
  static const Color shadowBlue = Color(0xFF7E8DA6);
  static const Color rainbow = Color(0xFF163B6E);

  // === Event / Category Colors ===
  static const List<Color> eventColors = [
    Color(0xFFE65100),
    Color(0xFF3D54AD),
    Color(0xFF1B5E20),
    Color(0xFFB71C1C),
    Color(0xFFCCCCCC),
  ];
}
