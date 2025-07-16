part of 'onboarding_screen.dart';

class _OnBoardingSceneContent extends StatefulWidget {
  const _OnBoardingSceneContent();

  @override
  State<_OnBoardingSceneContent> createState() => _OnBoardingContentState();
}

class _OnBoardingContentState extends State<_OnBoardingSceneContent> {
  final PageController _pageController = PageController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final pages = [
      {'title': context.l10n.titleOne, 'description': context.l10n.descOne},
      {'title': context.l10n.titleTwo, 'description': context.l10n.descTwo},
      {'title': context.l10n.titleThree, 'description': context.l10n.descThree},
    ];
    context.read<OnboardingCubit>().loadPages(pages);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent, // Replace with AppColors.primary
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loaded: (pages, currentPage) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    Assets.images.onboarding.path,
                    fit: BoxFit.cover,
                  ),
                  SafeArea(
                    child: Column(
                      children: [
                        Expanded(
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: pages.length,
                            onPageChanged: (index) {
                          context.read<OnboardingCubit>().setCurrentPage(index);
                            },
                            itemBuilder: (context, index) => const SizedBox(),
                          ),
                        ),
                        GestureDetector(
                          onHorizontalDragEnd: (details) {
                            if (details.primaryVelocity != null) {
                              if (details.primaryVelocity! < 0
                                  && currentPage < pages.length - 1) {
                                // Swipe left → next page
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              } else if (details.primaryVelocity! > 0
                                  && currentPage > 0) {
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
                              _showBottomSheet(context);
                              // context.router.push(const LoginRoute());
                            },
                          ),
                        ),

                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
  void _showBottomSheet(BuildContext context) {
      showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const BottomSheetWithMapScreen(),
    );
  }
}
