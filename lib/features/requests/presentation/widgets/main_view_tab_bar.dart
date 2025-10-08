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
              topLeft: Radius.circular(AppDimens.sm),
              topRight: Radius.circular(AppDimens.sm),
            ),
          ),
          child: DefaultTabController(
            length: 4,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.x2s),
                  child: TabBar(
                    labelPadding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.fXS),
                    tabAlignment: TabAlignment.start,
                    labelStyle: const TextStyle(
                        color: AppColors.white,
                        fontSize: AppDimens.iDefault,
                        fontWeight: FontWeight.bold
                    ),
                    indicator: BoxDecoration(
                      color: AppColors.lightPrimary,
                      borderRadius: BorderRadius.circular(
                          AppDimens.fXS),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: AppDimens.x2s),
                    isScrollable: true,
                    labelColor: AppColors.white,
                    unselectedLabelColor: AppColors.lightPrimary,
                    unselectedLabelStyle: const TextStyle(
                        fontSize: AppDimens.fL,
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
