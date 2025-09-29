import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_cubit.dart';
import 'package:hr_wazen/features/login/presentation/cubits/login_state.dart';

class RememberMe extends StatelessWidget {
  const RememberMe({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return Row(
          children: [
            Checkbox(value: state.isChecked,
                onChanged: (_) {
                  context.read<LoginCubit>().toggleRememberMe();
                } ),
             Text(context.l10n.rememberMe),
          ],
        );
      },
    );
  }
}