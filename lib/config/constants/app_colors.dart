import 'package:flutter/material.dart';

/// A collection of application-wide color constants.
///
/// These colors are used across the app to maintain consistent theming
/// and provide a centralized place for color management.
class AppColors {
  AppColors._();

  static const Color lightPrimary = Color(0xFF2DD4BF);
  static const Color darkPrimary = Color(0xFF0069aa);
  static const Color textFieldColor = Color(0xFFFBFBFB);

  /// Secondary (accent) color.
  static const Color lightSecondary = Color(0xFF00a0e4);
  static const Color darkSecondary = Color(0xFF00a0e4);

  /// Border and line color.
  static const Color lightComplementary = Color(0xFFf78f1e);
  static const Color darkComplementary = Color(0xFFf78f1e);
  static const Color borderContainer = Color(0xffF1ECEC);


  /// Background color.
  static const Color lightLavender = Color(0xFFe0e3e7);
  static const Color darkLavender = Color(0xFF262d34);

  /// Surface color.
  static const Color lightGrapes = Color(0xFFffffff);
  static const Color darkPurpleGrapes = Color(0xFF14181b);

  /// Primary body text and icon color.
  static const Color primaryTextDark = Color(0xFF14181b);
  static const Color primaryTextLight = Color(0xFFFFFFFF);

  /// Secondary body text and icon color.
  static const Color lightMetal = Color(0xFF57636c);
  static const Color darkMetal = Color(0xFF95a1ac);

  /// Filled button text and icon color.
  static const Color successColor = Color(0xFF249689);

  /// Outlined button text and icon color.
  static const Color errorColor = Color(0xFFff5963);

  /// Secondary hover effect color.
  static const Color warningColor = Color(0xFFF9CF58);

  /// Primary hover effect color.
  static const Color hoverColor = Color(0xFFFFFFFF);

  /// Modal overlay (scrim) color.
  static const Color scrimColor = Color(0x7F1D2428);

  /// Warning color.
  static const Color warningLight = Color(0xFFF9CF58);
  static const Color warningMedium = Color(0x99F9CF58);
  static const Color warningDark = Color(0x1AF9CF58);

  /// Error color.
  static const Color errorLight = Color(0xFFff5963);
  static const Color errorMedium = Color(0x99ff5963);
  static const Color errorDark = Color(0x1Aff5963);

  /// Success color.
  static const Color successLight = Color(0xFF249689);
  static const Color successMedium = Color(0x99249689);
  static const Color successDark = Color(0x1A249689);

  /// Supportive color.
  static const Color supportiveLight = Color(0xFFFFFFFF);
  static const Color supportiveMedium = Color(0x99FFFFFF);
  static const Color supportiveDark = Color(0x1AFFFFFF);

  /// Metal Deluxe dark theme color
  static const Color ghostWhite = Color(0xFFF9F8FD);
  static const Color steelBlue = Color(0xFF357AA9);
  static const Color chineseBronze = Color(0xFFCC842A);
  static const Color shadowBlue = Color(0xFF7e8da6);
  static const Color rainbow = Color(0xFF163B6E);

  ///app bar colors #E4E4FA
  static const Color notificationBorder = Color(0xE4E4FA);
  static const Color textBlueColor = Color(0xFF155E75);
  // Status Colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color errorRed = Color(0xFFF44336);

  // Background Colors
  static const Color grayBackground = Color(0xFFF5F5F5);
  static const Color cardSurface = Color(0xFFFFFFFF);

  // Text Colors
  static const Color textDarkGray = Color(0xFF212121);
  static const Color dividerLightGray = Color(0xFFE0E0E0);
  static const Color lightGrayColor = Color(0xff888888);

  // FAB Color
  static const Color fabAccent = Color(0xFF1788DE);

  // Task Status Colors
  static const Color pendingColor = warningOrange;
  static const Color inProgressColor = lightSecondary;
  static const Color doneColor = successGreen;

  // Additional UI Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;
  static const Color kBackgroundColor = Color(0xFFF5F5F5);
  static const Color kCardBackgroundColor = Color(0xFFFFFFFF);
  static const Color kLightGreenBackgroundColor = Color(0xFFE0F2F1);
  static const Color kDarkTextColor = Color(0xFF333333);
  static const Color kMediumTextColor = Color(0xFF666666);
  static const Color kLightTextColor = Color(0xFF999999);
  static const Color kRedTextColor = Color(0xFFE57373);
  static const Color kBorderColor = Color(0xFFE0E0E0);
  static const Color kIconColor = Color(0xFF757575);
  static const Color kDownloadIconColor = Color(0xFF26A69A);
  static const Color kEditIconColor = Color(0xFF4CAF50);
  static const Color kDeleteIconColor = Color(0xFFF44336);
  static const Color kStatusInProgressColor = Color(0xFFFFA726);
  static const Color kStatusApprovedColor = Color(0xFF66BB6A);
  static const Color kStatusRejectedColor = Color(0xFFEF5350);
  static const Color kCardShadowColor = Color(0x1A000000);
  static const Color kDividerColor = Color(0xFFEEEEEE);
  static const Color kChipBackgroundColor = Color(0xFFE0F2F1);
  static const Color kChipTextColor = Color(0xFF26A69A);
  static const Color kDateIconColor = Color(0xFF757575);
  static const Color kAttachmentIconColor = Color(0xFF42A5F5);
  static const Color kAttachmentTextColor = Color(0xFF424242);
  static const Color kAttachmentSizeColor = Color(0xFF757575);
  static const Color kCommentBackgroundColor = Color(0xFFF5F5F5);
  static const Color kCommentDateColor = Color(0xFF9E9E9E);
  static const Color kSendButtonColor = Color(0xFF26A69A);
  static const Color kInputHintColor = Color(0xFFBDBDBD);
  //apptextField
  static const boxBorderGray2 = Color(0xFFEFEFEF);
  static const hintGray = Color(0xFF828181);
  static const error = Color(0xFFEB5A5A);
  static const hide = Color(0x00000000);
  static const grayTextTitle = Color(0xFFB5B5B5);
  //onboarding indicator
  static const indicatorColor = Color(0xFF939393);
  static const containerColor = Color(0xFFFBFBFB);
  static const imgContainerColor = Color(0xFFECF7F6);
  static const filesBoxShadowColor = Color(0x269B9B9B);
  //container shadow
  static const shadowColor = Color(0x0A000000);
  static const Color blueSquare = Color(0xFF03A5C5);

  static const Color permissionIcon = Color(0xFF484C52);
  static const Color permissionFont = Color(0xFF666666);
  static const Color titleEventsColor = Color(0xFF15141F);
  static const Color descEventsColor = Color(0xFF000000);
  static const Color titleReqTypeColor = Color(0xFF9A999D);
  static const Color shadowxColor = Color(0x9B9B9B4D);

  static const Color lightGreenBackground = Color(0xFFD6F4F1);
  static const Color sectionDivider = Color(0xFFE3F7F6);
  static const Color containerShadow = Color(0xFF9B9B9B);
  // Text Colors
  static const Color darkText = Color(0xFF202124);
  static const Color grayLabel = Color(0xFF6E6E6E);
  static const Color whiteText = Colors.white;

  // Accent Colors
  static const Color redFlag = Color(0xFFFD4F5A);
  static const Color yellowFlag = Color(0xFFFEC22D);

  // Background Colors
  static const Color screenBackground = Color(0xFFF8F9FA);
  static const Color cardBackground = Colors.white;

  // Border and Shadow
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color shadowColor2 = Color(0x1A000000);
  static const Color primaryText = Color(0xFF1A1A1A);
  static const Color secondaryText = Color(0xFF6B7280);
  static const Color accentColor = Color(0xFF0267B3);
  static const Color replyButtonHover = Color(0xFF0C7CD1);
  static const Color dividerColor = Color(0xFFE5E7EB);
  static const BoxShadow cardShadow = BoxShadow(
    color: Color(0x1A000000),
    blurRadius: 4,
    offset: Offset(0, 2),
  );
  final evetsColor = const [
    Color(0xFFE65100),
    Color(0xFF3D54AD),
    Color(0xFF1B5E20),
    Color(0xFFB71C1C),
    Color(0xFFCCCCCC),
  ];
  static const eventColors= [
    Color(0xFFE65100),
    Color(0xFF3D54AD),
    Color(0xFF1B5E20),
    Color(0xFFB71C1C),
    Color(0xFFCCCCCC),
  ];
}
