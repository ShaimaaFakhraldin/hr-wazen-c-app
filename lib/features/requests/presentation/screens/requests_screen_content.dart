part of 'requests_screen.dart';

class _RequestsScreenContent extends StatelessWidget {
  const _RequestsScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(name: 'Elasaby', job: 'Mobile Dev', image: ''),
      body: Column(
        children: [
          const ColoredBox(
            color: AppColors.primary,
            child: CustomActionAppBarWidget(
              statistics: [
                {'number': '400', 'unit': 'Days', 'label': 'Late'},
                {'number': '12', 'unit': 'Hrs', 'label': 'Early'},
                {'number': '3', 'unit': 'Days', 'label': 'Absent'},
              ],
            ),
          ),
          _createRequest(context),
          _bottomTabBar(context)
        ],
      ),
    );
  }

  Widget _createRequest(BuildContext context){
    return Center(
        child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10,vertical: 10),
            margin: const EdgeInsets.symmetric(
                horizontal: 20,vertical: 20),
            decoration: BoxDecoration(
              borderRadius: AppBorders.borderRadiusSm10,
              border: Border.all(
                color: AppColors.notificationBorder.withValues(
                  alpha: AppDimens.alpha35,
                ),
              ),
            ),
            width: context.screenWidth,
            child:  Text(context.l10n.createRequest,
                style: const TextStyle(color: AppColors.white,fontSize: 18),
                textAlign: TextAlign.center
            )
        )
    );
  }

  Widget _bottomTabBar(BuildContext context){
    return Expanded(
      child: Container(
          width: context.screenWidth,
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppDimens.radiusXXXL),
              topRight: Radius.circular(AppDimens.radiusXXXL),
            ),
          ),
          child: DefaultTabController(
            length: 5,
            child: Column(
              children: [
                TabBar(
                  labelStyle: const TextStyle(
                      color: AppColors.white,
                      fontSize: AppDimens.fontSize18,
                      fontWeight: FontWeight.bold
                  ),
                  indicator: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(
                        AppDimens.spaceSmall10),
                  ),
                  padding: const EdgeInsets.symmetric(
                      vertical: AppDimens.padding20),
                  isScrollable: true,
                  labelColor: AppColors.white,
                  unselectedLabelColor: AppColors.primary,
                  unselectedLabelStyle: const TextStyle(
                    fontSize: AppDimens.fontSize14,
                      fontWeight: FontWeight.bold
                  ),
                  tabs:  [
                    Tab(text: context.l10n.allRequests),
                    Tab(text: context.l10n.approvalRequests),
                    Tab(text: context.l10n.acceptedRequests),
                    Tab(text: context.l10n.declinedRequests),
                    Tab(text: context.l10n.pendingRequests),
                  ],
                ),
                const Expanded(
                  child: TabBarView(
                    children: [
                      AllRequestsWidget(),
                      ApprovalRequestsWidget(),
                      AcceptedRequestsWidget(),
                      DeclinedRequestsWidget(),
                      PendingRequestsWidget(),
                    ],
                  ),
                ),
              ],
            ),
          )

      ),
    );
  }
}
