import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/language/language.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class SwitchLanguageWidget extends StatelessWidget {
  const SwitchLanguageWidget({required this.isScrollable, super.key});

  final bool isScrollable;

  @override
  Widget build(BuildContext context) {
    final languageCubit = context.read<LanguageCubit>()
      ..loadListLanguage(context)
      ..loadLanguage(context: context);
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        return ListView.separated(
          shrinkWrap: !isScrollable,
          physics: isScrollable
              ? const BouncingScrollPhysics()
              : const NeverScrollableScrollPhysics(),
          itemCount: languageCubit.appLocales.length,
          separatorBuilder: (_, int index) => Divider(
            height: 1,
            color: context.titleMedium?.color?.withValues(alpha: 0.13),
          ),
          itemBuilder: (BuildContext context, int index) {
            return InkWell(
              onTap: () {
                languageCubit.languageChanged(
                  code: languageCubit.appLocales[index].code,
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 25),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      languageCubit.appLocales[index].flag,
                      width: 28,
                      height: 28,
                    ),
                    const SizedBox(width: AppDimens.x4s),
                    Expanded(
                      child: Text(
                        languageCubit.appLocales[index].language,
                        style: context.labelMedium!.copyWith(fontSize: 18),
                      ),
                    ),
                    Visibility(
                      visible:
                          languageCubit.selectedLanguage.languageCode ==
                          languageCubit.appLocales[index].code,
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.primary,
                          shape: BoxShape.circle,
                        ),
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
