part of 'requests_screen.dart';

class _RequestsScreenContent extends StatelessWidget {
  const _RequestsScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightPrimary,
      appBar: CustomAppBar(name: 'Elasaby', job: 'Mobile Dev', image: ''),
      body: const Column(
        children: [
          CustomActionAppBarWidget(
            statistics: [
              {'number': '400', 'unit': 'Days', 'label': 'Late'},
              {'number': '12', 'unit': 'Hrs', 'label': 'Early'},
              {'number': '3', 'unit': 'Days', 'label': 'Absent'},
            ],
          ),
          CreateRequest(),
          MainViewTabBar(),
        ],
      ),
    );
  }
}
