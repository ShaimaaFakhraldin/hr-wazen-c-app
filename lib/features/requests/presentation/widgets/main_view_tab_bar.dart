import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';

class MainViewTabBar extends StatelessWidget {
  const MainViewTabBar({super.key});

  @override
  Widget build(BuildContext context) {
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
            length: 4,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.padding20),
                  child: TabBar(
                    labelPadding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.padding10),
                    tabAlignment: TabAlignment.start,
                    labelStyle: const TextStyle(
                        color: AppColors.white,
                        fontSize: AppDimens.fontSize18,
                        fontWeight: FontWeight.bold
                    ),
                    indicator: BoxDecoration(
                      color: AppColors.lightPrimary,
                      borderRadius: BorderRadius.circular(
                          AppDimens.spaceSmall10),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: AppDimens.padding20),
                    isScrollable: true,
                    labelColor: AppColors.white,
                    unselectedLabelColor: AppColors.lightPrimary,
                    unselectedLabelStyle: const TextStyle(
                        fontSize: AppDimens.fontSize14,
                        fontWeight: FontWeight.bold
                    ),
                    tabs:  [
                      Tab(text: context.l10n.allRequests),
                      // Tab(text: context.l10n.approvalRequests),
                      Tab(text: context.l10n.acceptedRequests),
                      Tab(text: context.l10n.declinedRequests),
                      Tab(text: context.l10n.pendingRequests),
                    ],
                  ),
                ),
                const Expanded(
                  child: TabBarView(
                      physics: NeverScrollableScrollPhysics(),
                    children: [
                      AllRequestsWidget(),
                      // ApprovalRequestsWidget(),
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
