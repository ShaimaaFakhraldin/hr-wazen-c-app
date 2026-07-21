import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({
    required this.emptyMessage,
    this.avatar,
    super.key,
  });

  final Widget? avatar;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            avatar ??
                Assets.svg.svgEmptyAvatar.svg(
                  height: 300,
                ),
            const SizedBox(height: 16),
            Text(
              emptyMessage,
              textAlign: TextAlign.center,
              style: context.bodyLarge?.copyWith(
                color: ThemeColors.neutral700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
