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
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: context.surface,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: context.isDarkMode
                ? AssetImage(Assets.images.darkBackground.path)
                : AssetImage(Assets.images.onboarding.path),
            fit: BoxFit.cover,
          ),
        ),
        child: BlocBuilder<OnboardingCubit, OnboardingState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loaded: (pages, currentPage) {
                return Column(
                 // mainAxisSize: MainAxisSize.min,
                  children: [
                    // Flexible PageView that adapts to available space
                    Flexible(
                      flex: 3,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: pages.length,
                        onPageChanged: (index) {
                          context.read<OnboardingCubit>().setCurrentPage(index);
                        },
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.all(20),
                          child: Assets.images.boardingIcon.image(
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Flexible content (text + button)
                    Flexible(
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
