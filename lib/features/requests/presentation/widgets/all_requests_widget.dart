import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/presentation/widgets/accepted_declined_requests_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

class AllRequestsWidget extends StatelessWidget {
  const AllRequestsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.padding10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppDimens.spaceSmall10,),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.padding10,
              ),
              child: Text(context.l10n.acceptedRequests,
                style: const TextStyle(
                    fontSize: AppDimens.fontSize18,
                    fontWeight: FontWeight.bold
                ),),
            ),
            const SizedBox(height: AppDimens.spaceSmall10,),
            SizedBox(
              height:context.screenHeight > 855 ?
              context.screenHeight*AppDimens.alpha09 :
              context.screenHeight*AppDimens.alpha12 ,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 2,
                scrollDirection: Axis.horizontal,
                itemBuilder:(context,index)=>
                    AcceptedDeclinedRequestsWidget(
                      title: 'زيادة مرتب',
                      // this value from backend
                      image: Assets.images.acceptCircle.path,),
              ),
            ),
            const SizedBox(height: AppDimens.spaceSmall20,),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.padding10,
              ),
              child: Text(context.l10n.declinedRequests,
                style: const TextStyle(
                    fontSize: AppDimens.fontSize18,
                    fontWeight: FontWeight.bold
                ),),
            ),
            const SizedBox(height: AppDimens.spaceSmall10,),
            SizedBox(
              height: context.screenHeight > 855 ?
              context.screenHeight*AppDimens.alpha09 :
              context.screenHeight*AppDimens.alpha12,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 2,
                scrollDirection: Axis.horizontal,
                itemBuilder:(context,index)=>
                    AcceptedDeclinedRequestsWidget(
                      title: 'رفع التأمين',
                      // this value from backend
                      image: Assets.images.declinedCircle.path,),
              ),
            ),
            const SizedBox(height: AppDimens.spaceSmall20,),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.padding10,
              ),
              child: Text(context.l10n.pendingRequests,
                style: const TextStyle(
                    fontSize: AppDimens.fontSize18,
                    fontWeight: FontWeight.bold
                ),),
            ),
            const SizedBox(height: AppDimens.spaceSmall10,),
            SizedBox(
              height: context.screenHeight > 855 ?
              context.screenHeight*AppDimens.alpha09 :
              context.screenHeight*AppDimens.alpha12,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 2,
                scrollDirection: Axis.horizontal,
                itemBuilder:(context,index)=>
                    AcceptedDeclinedRequestsWidget(
                      title: 'اجازة سنوية',
                      // this value from backend
                      image: Assets.images.clock.path,),
              ),
            ),
            const SizedBox(height: AppDimens.spaceSmall20,),

          ],
        ),
      ),
    );
  }
}
