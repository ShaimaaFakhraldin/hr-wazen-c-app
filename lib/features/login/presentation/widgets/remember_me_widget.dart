import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_cubit.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_state.dart';
import 'package:hr_wazen/features/login/presentation/widgets/custom_check_button.dart';

class RememberMe extends StatelessWidget {
  const RememberMe({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return Row(
          children: [
            CustomCheckButton(
              size: 18,
              isChecked: state.isChecked,
              onTap: () => context.read<LoginCubit>().toggleRememberMe(),
              checkedColor: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 10),
            Text(context.l10n.rememberMe),
          ],
        );
      },
    );
  }
}
