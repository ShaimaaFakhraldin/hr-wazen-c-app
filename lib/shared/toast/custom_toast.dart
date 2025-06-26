import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/core/theme/theme_colors.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

/// Enum representing different types of toast notifications.
enum ToastType { simple, success, warning, error, info }

/// A container for the color scheme used in toast notifications.
class ToastColors {
  /// Constructor for [ToastColors].
  /// [background]: Background color of the toast.
  /// [iconColor]: Color of the icon in the toast.
  /// [textColor]: Color of the text in the toast (default is black).
  const ToastColors({
    required this.background,
    required this.iconColor,
    this.textColor = Colors.black,
  });

  final Color background;
  final Color iconColor;
  final Color textColor;
}

/// A singleton class for displaying custom toast notifications.
class CustomToast {
  /// Private singleton instance.
  static final CustomToast _instance = CustomToast();

  /// Getter for the singleton instance.
  static CustomToast get instance => _instance;

  /// Displays a toast notification.
  ///
  /// [message]: The message to be displayed in the toast.
  /// [type]: The type of toast (default is [ToastType.simple]).
  /// [duration]: The duration (in seconds) for which the toast will be visible.
  /// [isIconLeft]: Whether the icon should appear to the
  /// left of the message (default is true).
  void showToast(
    String message, {
    ToastType type = ToastType.simple,
    int duration = 5,
    bool isIconLeft = true,
  }) {
    // Ensure the message is not empty.
    assert(message.isNotEmpty, 'Toast message cannot be empty');

    // Fetch the color scheme and icon path for the specified toast type.
    final colors = _getToastColors(type);

    // Display the toast with the specified parameters.
    _showToastBody(
      message: message,
      background: colors.background,
      iconColor: colors.iconColor,
      textColor: colors.textColor,
      duration: duration,
      isIconLeft: isIconLeft,
    );
  }

  /// Fetches the color scheme for a specified toast type.
  ToastColors _getToastColors(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const ToastColors(
          background: ThemeColors.successToastColor,
          iconColor: ThemeColors.successColor,
        );
      case ToastType.warning:
        return const ToastColors(
          background: ThemeColors.warringToastColor,
          iconColor: ThemeColors.warringToastIconColor,
        );
      case ToastType.error:
        return const ToastColors(
          background: ThemeColors.errorToastColor,
          iconColor: ThemeColors.errorColor,
          textColor: ThemeColors.errorToastTextColor,
        );
      case ToastType.info:
        return const ToastColors(
          background: ThemeColors.infoToastColor,
          iconColor: ThemeColors.infoToastIconColor,
        );
      case ToastType.simple:
        return const ToastColors(
          background: ThemeColors.toastBackground,
          iconColor: ThemeColors.toastIconColor,
        );
    }
  }

  /// Fetches the icon path for a specified toast type.

  /// Core method to build and display the toast UI.
  void _showToastBody({
    required String message,
    required Color background,
    required Color iconColor,
    required bool isIconLeft,
    int duration = 2,
    Color textColor = Colors.black,
  }) {
    BotToast.showCustomNotification(
      duration: Duration(seconds: duration),
      onlyOne: true, // Ensures only one toast is displayed at a time.
      toastBuilder: (_) => _buildToastCard(
        message: message,
        background: background,
        iconColor: iconColor,
        textColor: textColor,
        isIconLeft: isIconLeft,
      ),
    );
  }

  /// Constructs the toast card widget with specified attributes.
  Widget _buildToastCard({
    required String message,
    required Color background,
    required Color iconColor,
    required Color textColor,
    required bool isIconLeft,
  }) {
    return Card(
      color: background,
      elevation: 0,
      // Flat design without elevation.
      margin: const EdgeInsets.symmetric(horizontal: 12),
      clipBehavior: Clip.antiAlias,
      // Ensures rounded corners.
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          10,
        ), // Rounded corners for the card.
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min, // Adjusts size to fit content.
          children: <Widget>[
            // Icon (conditionally positioned).
            if (isIconLeft)
              Container(
                margin: const EdgeInsetsDirectional.only(end: 10),
                child: SvgPicture.asset(
                  Assets.svg.icInfo.path,
                  colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                ),
              ),
            // Message text.
            Flexible(
              child: Text(
                message,
                maxLines: 3,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                // Handles long text gracefully.
                style: TextStyle(
                  fontSize: 15,
                  color: textColor,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
            // Icon (conditionally positioned).
            if (!isIconLeft)
              Container(
                margin: const EdgeInsetsDirectional.only(start: 10),
                child: SvgPicture.asset(
                  Assets.svg.icInfo.path,
                  colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
