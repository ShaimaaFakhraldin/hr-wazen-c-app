import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/shared/shared.dart';

class CountdownView extends StatelessWidget {
  const CountdownView({
    required this.minutes,
    required this.onResetReady,
    required this.isLoading,
    required this.resumeTimer,
    super.key,
  });

  final int minutes;
  final VoidCallback onResetReady;
  final bool isLoading;
  final bool resumeTimer;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<CountdownCubit>()..startTimer(minutes);
        return cubit;
      },
      child: _CountdownDisplay(
        onResetReady: onResetReady,
        isLoading: isLoading,
        minutes: minutes,
        resumeTimer: resumeTimer,
      ),
    );
  }
}

class _CountdownDisplay extends StatelessWidget {
  const _CountdownDisplay({
    required this.minutes,
    required this.onResetReady,
    required this.isLoading,
    required this.resumeTimer,
  });

  final int minutes;
  final VoidCallback onResetReady;
  final bool isLoading;
  final bool resumeTimer;

  @override
  Widget build(BuildContext context) {
    final timerCubit = context.read<CountdownCubit>();

    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (context, state) {
        final isCompleted = state.maybeWhen(
          completed: () => true,
          orElse: () => false,
        );
        if (isLoading && !isCompleted) {
          timerCubit.pauseTimer();
        } else if (!isCompleted && !isLoading) {
          timerCubit.resumeTimer();
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              state.maybeWhen(
                running: timerCubit.formatDuration,
                paused: timerCubit.formatDuration,
                completed: () => context.l10n.notReceivedOTP,
                orElse: () => context.l10n.notReceivedOTP,
              ),
              textAlign: TextAlign.center,
              style: context.labelSmall?.copyWith(
                fontSize: AppDimens.x4s,
                color: ThemeColors.neutral700,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: AppDimens.spaceSmall10),
            InkWell(
              onTap: isCompleted
                  ? () {
                      timerCubit.startTimer(minutes);
                      onResetReady();
                    }
                  : null,
              child: Container(
                padding: const EdgeInsets.only(bottom: 2),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isCompleted
                          ? context.colorScheme.secondary
                          : Colors.grey,
                      width: 1.2,
                    ),
                  ),
                ),
                child: Text(
                  context.l10n.english,
                  style: context.labelSmall?.copyWith(
                    fontSize: AppDimens.x4s,
                    fontWeight: FontWeight.bold,
                    color: isCompleted
                        ? context.colorScheme.secondary
                        : Colors.grey,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
