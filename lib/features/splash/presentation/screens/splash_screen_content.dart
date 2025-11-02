part of 'splash_screen.dart';

class _SplashScreenContent extends StatelessWidget {
  const _SplashScreenContent();

  @override
  Widget build(BuildContext context) {
    final splashCubit = context.read<SplashCubit>();

    return Scaffold(
      backgroundColor: context.surface,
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
                    initial: () => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 100),
                            child: Lottie.asset(
                              Assets.lottie.animationLoading,
                              repeat: true,
                              animate: true,
                              width: 150,
                              height: 150,
                            ),
                          ),
                        ],
                      ),
                    ),
                    loading: () => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 100),
                            child: Lottie.asset(
                              Assets.lottie.animationLoading,
                              repeat: true,
                              animate: true,
                              width: 150,
                              height: 150,
                            ),
                          ),
                        ],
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
