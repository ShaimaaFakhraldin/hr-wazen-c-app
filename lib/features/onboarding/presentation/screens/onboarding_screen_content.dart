

part of 'onboarding_screen.dart';

class _OnBoardingSceneContent extends StatefulWidget {
  const _OnBoardingSceneContent({super.key});

  @override
  State<_OnBoardingSceneContent> createState() => _OnBoardingContentState();
}

class _OnBoardingContentState extends State<_OnBoardingSceneContent> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'title': 'كل مهامك اليومية مرتبة وتحت تحكّمك الكامل',
      'description': 'تابع كل مهامك اليومية، نظّم أولوياتك، واشعر بالإنجاز حين تكمّل كل مهمة بخطوات سهلة وواضحة تساعدك في التركيز على شغلك.',
    },
    {
      'title': 'تواصل فوري وفعّال مع زملاءك وفريق العمل',
      'description': 'تواصل مع الفريق، تابع آخر التحديثات، واستفسر عن أي شيء يخص الموارد البشرية بشكل مباشر، وكل هذا من داخل التطبيق نفسه.',
    },
    {
      'title': 'أنجز مهامك بكل سهولة  من جوالك',
      'description': 'من خلال تطبيق وازن تقدر تراجع وتوافق على كل الطلبات والمعاملات الإدارية بضغطة زر، في أي وقت وأي مكان، وبشكل رسمي وآمن.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            Assets.images.onboarding.path,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child:  Column(
              children: [
                Expanded(
                  child: PageView.builder(
                      controller: _pageController,
                      itemCount: _pages.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemBuilder: (context, index)=> _buildBoardingContent(index)
                  ),
                ),

              ],
            ),
          )
        ],
      ),
    );
  }



  Widget _buildPageIndicator() {
    return   Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_pages.length, (index)
      {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 20),
          width: _currentPage == index ? 16 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == index ? AppColors.primary : Colors.grey,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

Widget _buildPageButton (){
    return  Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10),
      child: ElevatedButton(
        onPressed: () {
          if (_currentPage == _pages.length - 1) {
            /// TODO
            //context.router.push(const LoginRoute());
          } else {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(12)
          ),
          backgroundColor: AppColors.primary,

        ),
        child: Text(_currentPage ==
            _pages.length - 1 ?
        'Get Started' : 'Next',style :
        const TextStyle(
            color: Colors.white
        ),),
      ),
    );
}

Widget _buildBoardingContent(int index){
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _pages[index]['title']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: AppDimens.x2s,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  _pages[index]['description']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: AppDimens.x7s,
                    color: AppColors.indicatorColor,
                  ),
                ),
                _buildPageIndicator(),
                _buildPageButton(),
              ],
            ),
          ),

        ],
      ),
    );
}
}



