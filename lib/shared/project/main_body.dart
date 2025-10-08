import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

class MainBody extends StatelessWidget {
  const MainBody({
    required this.header,
    required this.mainView,
    this.isScrollable = true,
    super.key,
  });

  final Widget header;
  final Widget mainView;
  final bool isScrollable;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
        body: isScrollable ? scrollView(context) : noScrollView(context)
    );
  }

  Widget noScrollView(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: context.screenHeight + (context.screenHeight * .5),
      ),
      child: Column(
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
                  child: mainView,
                ),
              ),
            ),
          ),
        ],
      ),

    );
  }

  Widget scrollView(BuildContext context) {
    return SingleChildScrollView(
      child: noScrollView(context),
    );
  }
}
