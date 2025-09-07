import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/security/presentation/cubits/security_cubit.dart';
import 'package:hr_wazen/features/security/presentation/cubits/security_state.dart';

class ValidationContainer extends StatelessWidget {
  const ValidationContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.fontSize16,
            vertical: AppDimens.fontSize12,
          ),
          decoration: BoxDecoration(
            color: AppColors.containerColor,
            borderRadius: BorderRadius.circular(AppDimens.fontSize16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCondition(
                context,
                "الطول الأدنى: مثلاً 8 أحرف أو أكثر.",
                state.hasMinLength,
              ),
              _buildCondition(
                context,
                "على الأقل حرف واحد باللغة الإنجليزية كبير (A–Z).",
                state.hasUppercase,
              ),
              _buildCondition(
                context,
                "على الأقل حرف واحد باللغة الإنجليزية صغير (a–z).",
                state.hasLowerCase,
              ),
              _buildCondition(
                context,
                "وجود رقم: على الأقل رقم واحد (0–9).",
                state.hasNumber,
              ),
              _buildCondition(
                context,
                "وجود رمز خاص: مثل !@#%^&*()_+.",
                state.hasSpecialChar,
              ),
              _buildCondition(
                context,
                "تطابق كلمة المرور",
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
        "• $text",
        style: TextStyle(
          fontSize: 14,
          color: met ? context.primary : Colors.grey,
          fontWeight: met ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
