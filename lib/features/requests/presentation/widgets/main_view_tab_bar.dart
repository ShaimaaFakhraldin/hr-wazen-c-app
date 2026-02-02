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
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: const BorderRadius.only(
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
                  vertical: AppDimens.x2s,
                  horizontal: AppDimens.x2s,
                ),
                child: TabBar(
                  // 'fill' ensures the background/indicator takes up all available space
                  tabAlignment: TabAlignment.fill,
                  isScrollable: false,

                  // Setting labelPadding to a very small value prevents text from being pushed out
                  labelPadding: const EdgeInsets.symmetric(horizontal: 2.0),

                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    color: context.primary,
                    borderRadius: BorderRadius.circular(AppDimens.fXS),
                  ),
                  labelStyle: context.labelLarge?.copyWith(
                    color: AppColors.white,
                    fontSize: AppDimens.iDefault,
                    fontWeight: FontWeight.bold,
                  ),
                  labelColor: AppColors.white,
                  unselectedLabelColor: context.primary,
                  unselectedLabelStyle: const TextStyle(
                    // Ensure the font size here isn't larger than the selected one
                    fontSize: AppDimens.fL,
                    fontWeight: FontWeight.bold,
                  ),
                  tabs: [
                    // We use FittedBox to ensure the text shrinks slightly rather than cutting off
                    Tab(child: FittedBox(fit: BoxFit.scaleDown, child: Text(context.l10n.allRequests))),
                    Tab(child: FittedBox(fit: BoxFit.scaleDown, child: Text(context.l10n.acceptedRequests))),
                    Tab(child: FittedBox(fit: BoxFit.scaleDown, child: Text(context.l10n.declinedRequests))),
                    Tab(child: FittedBox(fit: BoxFit.scaleDown, child: Text(context.l10n.pendingR))),
                  ],
                ),
              ),
              const Expanded(
                child: TabBarView(
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    AllRequestsWidget(),
                    AcceptedRequestsWidget(),
                    DeclinedRequestsWidget(),
                    PendingRequestsWidget(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}