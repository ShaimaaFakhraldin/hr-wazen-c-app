import 'package:animations/animations.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:flutter/material.dart';

class CustomOpenContainer extends StatelessWidget {
  const CustomOpenContainer({
    required this.openChild,
    required this.closedChild,
    this.tappable = true,
    super.key,
  });

  final Widget closedChild;
  final Widget openChild;
  final bool tappable;

  @override
  Widget build(BuildContext context) {
    return OpenContainer(
      closedElevation: 0,
      openElevation: 0,
      closedShape:
          context.theme.cardTheme.shape ?? const RoundedRectangleBorder(),
      tappable: tappable,
      closedColor: Colors.transparent,
      middleColor: Colors.transparent,
      openColor: Colors.transparent,
      openBuilder: (context, action) => openChild,
      closedBuilder: (context, action) => closedChild,
    );
  }
}
