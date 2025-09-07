part of 'splash_screen.dart';

class _SplashScreenContent extends StatelessWidget {
  const _SplashScreenContent();

  @override
  Widget build(BuildContext context) {
    final splashCubit = context.read<SplashCubit>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppDimens.x5s),
            Expanded(
              child: BlocConsumer<SplashCubit, SplashState>(
                listener: (previous, current) {
                  current.whenOrNull(error: (error) {});
                },
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(
                      child: CircularProgressIndicator(
                        backgroundColor: ThemeColors.primary,
                        color: ThemeColors.primaryLight,
                      ),
                    ),
                    loading: () => const Center(
                      child: CircularProgressIndicator(
                        backgroundColor: ThemeColors.primary,
                        color: ThemeColors.primaryLight,
                      ),
                    ),
                    error: (error) {
                      return ErrorView(
                        error: error,
                        onRetry: splashCubit.getAppVersion,
                      );
                    },
                    getAppVersionSuccess:
                        (AppVersionModel appVersionModel, String routName) =>
                            const SizedBox(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
