import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

class MainScrollBody extends StatelessWidget {
  const MainScrollBody({
    required this.header,
    required this.mainView,
    this.isScrollable = false,
    super.key,
    this.onRefresh,
  });

  final Widget header;
  final Widget mainView;
  final bool isScrollable;
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      body: isScrollable ? scrollView(context) : noScrollView(context),
    );
  }

  Widget noScrollView(BuildContext context) {
    return Column(
      children: [
        header,
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(AppDimens.r3XL),
              topRight: Radius.circular(AppDimens.r3XL),
            ),

            child: Container(
              color: Colors.white,
              width: context.screenWidth,

              child: Container(
                decoration: BoxDecoration(
                  color: context.surface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppDimens.sm),
                    topRight: Radius.circular(AppDimens.sm),
                  ),
                ),
                child: RefreshIndicator.adaptive(
                  onRefresh: () async {
                    if (onRefresh != null) {
                      await onRefresh!();
                    }
                  },
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight:
                            context.screenHeight + (context.screenHeight * .5),
                      ),
                      child: mainView,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget scrollView(BuildContext context) {
    return RefreshIndicator.adaptive(
      onRefresh: () async {
        if (onRefresh != null) {
          await onRefresh!();
        }
      },
      child: SingleChildScrollView(
        child: noScrollView(context),
      ),
    );
  }
}
