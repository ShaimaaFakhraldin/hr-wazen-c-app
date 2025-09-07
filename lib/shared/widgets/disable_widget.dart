import 'package:flutter/material.dart';

class DisableWidget extends StatelessWidget {
  const DisableWidget({
    required this.isDisabled,
    required this.child,
    super.key,
  });

  final bool isDisabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? 0.7 : 1.0,
      child: IgnorePointer(
        ignoring: isDisabled,
        child: child,
      ),
    );
  }
}
