part of 'onboarding_screen.dart';

class _OnBoardingSceneContent extends StatefulWidget {
  const _OnBoardingSceneContent();

  @override
  State<_OnBoardingSceneContent> createState() => _OnBoardingContentState();
}

class _OnBoardingContentState extends State<_OnBoardingSceneContent> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface, // Replace with AppColors.lightPrimary
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: context.isDarkMode
                ? AssetImage(Assets.images.darkBackground.path)
                : AssetImage(Assets.images.onboarding.path), // your image path
            fit: BoxFit.cover,
          ),
        ),
        child: BlocBuilder<OnboardingCubit, OnboardingState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loaded: (pages, currentPage) {
                return Column(
                  children: [
                    Expanded(
                      flex: 2,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: pages.length,
                        onPageChanged: (index) {
                          context.read<OnboardingCubit>().setCurrentPage(
                            index,
                          );
                        },
                        itemBuilder: (context, index) => Container(
                          margin: EdgeInsetsGeometry.all(
                            index != 1 ? 6 : 100,
                          ),
                          child: Lottie.asset(
                            pages[index].image,
                            repeat: true,
                            animate: true,
                            width: index != 1 ? 150 : 100,
                            height: index != 1 ? 150 : 100,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: GestureDetector(
                        onHorizontalDragEnd: (details) {
                          if (details.primaryVelocity != null) {
                            if (details.primaryVelocity! < 0 &&
                                currentPage < pages.length - 1) {
                              // Swipe left → next page
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else if (details.primaryVelocity! > 0 &&
                                currentPage > 0) {
                              // Swipe right → previous page
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          }
                        },
                        child: BoardingContentWidget(
                          pages: pages,
                          currentPage: currentPage,
                          index: currentPage,
                          pageController: _pageController,
                          onFinish: () {
                            context.router.push(const LoginRoute());
                          },
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
