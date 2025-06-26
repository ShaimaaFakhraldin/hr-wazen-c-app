import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';

class SelectTextWidget extends StatelessWidget {
  const SelectTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(context.l10n.english, style: context.titleLarge);
  }
}
