import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/presentation/cubit/language_cubit.dart';
import 'package:hr_wazen/shared/shared.dart';

class ContinueLanguageButtonWidget extends StatelessWidget {
  const ContinueLanguageButtonWidget({required this.isFromSetting, super.key});

  final bool isFromSetting;

  @override
  Widget build(BuildContext context) {
    final languageCubit = context.read<LanguageCubit>();
    return PrimaryButton(
      onPressed: () {
        if (isFromSetting) {
          Navigator.pop(context);
        }
        languageCubit.saveLanguage();
      },
      text: isFromSetting ? context.l10n.english : context.l10n.english,
    );
  }
}
