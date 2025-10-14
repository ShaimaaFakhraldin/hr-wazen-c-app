import 'package:hr_wazen/config/config.dart';
import 'package:flutter/material.dart';

/// A container widget that provides consistent padding
/// for page content across the app.
///
/// This widget wraps page content with standardized padding and SafeArea
/// to ensure consistent layout spacing throughout the application.
/// It should be used as the root container for page content.
///
/// Example usage:
/// ```dart
/// Scaffold(
///   body: PageContainer(
///     child: Column(
///       children: [
///         Text('Page content here'),
///       ],
///     ),
///   ),
/// )
/// ```
class PageContainer extends StatelessWidget {
  /// Creates a [PageContainer] with the specified [child].
  ///
  /// The [child] parameter is required and cannot be null.
  const PageContainer({
    required this.child,
    super.key,
    this.horizontalPadding,
    this.verticalPadding,
    this.decoration,
  });

  /// The widget to be wrapped with standard page padding.
  ///
  /// This child will be wrapped with [SafeArea] and padding specified in
  final Widget child;
  final double? horizontalPadding;
  final double? verticalPadding;
  final Decoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: decoration,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding ?? AppDimens.x3s,
        vertical: verticalPadding ?? AppDimens.x3s,
      ),
      child: child,
    );
  }
}
