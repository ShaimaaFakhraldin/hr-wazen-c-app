import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';

class MainBody extends StatelessWidget {
   const MainBody({required this.header, required this.mainView,
     this.scroll=true ,super.key});
  final Widget header;
  final Widget mainView;
  final bool scroll;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      body: SingleChildScrollView(
        physics:scroll
            ? const BouncingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: context.screenHeight + (context.screenHeight * .5),
          ),
          child: Column(
            children: [
              header,
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppDimens.spaceLarge),
                    topRight: Radius.circular(AppDimens.spaceLarge),
                  ),

                  child: Container(
                    color: Colors.white,
                    width: context.screenWidth,

                    child: Container(
                      decoration: BoxDecoration(
                        color: context.surface,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(AppDimens.radiusXXXL),
                          topRight: Radius.circular(AppDimens.radiusXXXL),
                        ),
                      ),
                      child: mainView,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
