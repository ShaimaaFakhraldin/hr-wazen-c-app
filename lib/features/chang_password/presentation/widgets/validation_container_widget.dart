import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';


class ValidationContainer extends StatelessWidget {
  const ValidationContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.fXL,
            vertical: AppDimens.fM,
          ),
          decoration: BoxDecoration(
            color: AppColors.filesBoxShadowColor,
            borderRadius: BorderRadius.circular(AppDimens.fXL),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCondition(
                context,
               context.l10n.validationMsg1,
                state.hasMinLength,
              ),
              _buildCondition(
                context,
                context.l10n.validationMsg2,
                state.hasUppercase,
              ),
              _buildCondition(
                context,
                context.l10n.validationMsg3,
                state.hasLowerCase,
              ),
              _buildCondition(
                context,
                context.l10n.validationMsg4,
                state.hasNumber,
              ),
              _buildCondition(
                context,
                context.l10n.validationMsg5,
                state.hasSpecialChar,
              ),
              _buildCondition(
                context,
                context.l10n.validationMsg6,
                state.passwordsMatch,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCondition(BuildContext context, String text, bool met) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        '• $text',
        style: context.labelMedium?.copyWith(
          fontSize: 14,
          color: met ? context.primary : Colors.grey,
          fontWeight: met ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
