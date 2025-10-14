import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

class SectionBuilderCardWidget extends StatelessWidget {
  const SectionBuilderCardWidget({
    required this.child,
    this.withShadow = false,
    super.key,
  });

  final Widget child;
  final bool withShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: child,
    );
  }
}
