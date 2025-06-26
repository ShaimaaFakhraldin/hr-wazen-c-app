import 'package:flutter/material.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({required this.onSearch, this.controller, super.key});

  final ValueChanged<String> onSearch;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return InputField(
      prefix: Container(
        padding: const EdgeInsets.all(15),
        height: 18,
        width: 18,
        child: Assets.svg.icSearchIcon.svg(),
      ),
      controller: controller,
      hint: context.l10n.english,
      onSubmit: onSearch,
    );
  }
}
