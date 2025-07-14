part of 'onboarding_screen.dart';

class _OnBoardingSceneContent extends StatefulWidget {
  const _OnBoardingSceneContent({super.key});

  @override
  State<_OnBoardingSceneContent> createState() => _OnBoardingContentState();
}

class _OnBoardingContentState extends State<_OnBoardingSceneContent> {
  final PageController _pageController = PageController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
        return state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
            loaded:(pages,currentPage) {
              return  Stack(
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
                                setState(() {
                                  //currentPage = index;
                                  context.read<OnboardingCubit>().setCurrentPage(index);
                                });
                              },
                              itemBuilder: (context, index)
                                 {
                                   return BoardingContentWidget(
                                     pages: pages,
                                     currentPage: currentPage,
                                     index: index,
                                     pageController: _pageController,
                                     onFinish: () {
                                       // context.router.push(const LoginRoute());
                                     },
                                   );
                                 }
                          ),
                        ),

                      ],
                    ),
                  )
                ],
              );
          },
           );},
      ),
    );
  }



}



