import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/features/security/presentation/cubits/security_cubit.dart';
import 'package:hr_wazen/features/security/presentation/cubits/security_state.dart';

class ValidationContainer extends StatelessWidget {
  const ValidationContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<SecurityCubit, SecurityState>(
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
              _buildCondition("الطول الأدنى: مثلاً 8 أحرف أو أكثر.", state.hasMinLength),
              _buildCondition("على الأقل حرف واحد باللغة الإنجليزية كبير (A–Z).", state.hasUppercase),
              _buildCondition("على الأقل حرف واحد باللغة الإنجليزية صغير (a–z).", state.hasLowerCase),
              _buildCondition("وجود رقم: على الأقل رقم واحد (0–9).", state.hasNumber),
              _buildCondition("وجود رمز خاص: مثل !@#%^&*()_+.", state.hasSpecialChar),
              _buildCondition("تطابق كلمة المرور", state.passwordsMatch),
            ],
          ),
        );
      },
    )
    ;
  }

  Widget _buildCondition(String text, bool met) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        "• $text",
        style: TextStyle(
          fontSize: 14,
          color: met ? AppColors.primary : Colors.grey,
          fontWeight: met ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
