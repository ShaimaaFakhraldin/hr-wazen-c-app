import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';

class AllRequestsWidget extends StatefulWidget {
  const AllRequestsWidget({super.key});

  @override
  State<AllRequestsWidget> createState() => _AllRequestsWidgetState();
}

class _AllRequestsWidgetState extends State<AllRequestsWidget> {

  @override
  void initState() {
    context.read<RequestsCubit>().loadAllRequestsData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestsCubit, RequestsState>(
      listener: (context, state) {},
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          loading:()=>LoadingListView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AcceptedDeclinedRequestsWidget(
                    title: 'abdelrhman elkasaby',
                    date: '22-02-2022',
                    no: '123456',
                    image: Assets.images.acceptCircle.path,),
                  AcceptedDeclinedRequestsWidget(
                    title: 'abdelrhman elkasaby',
                    date: '22-02-2022',
                    no: '123456',
                    image: Assets.images.declinedCircle.path,),
                  AcceptedDeclinedRequestsWidget(
                    title: 'abdelrhman elkasaby',
                    date: '22-02-2022',
                    no: '123456',
                    image: Assets.images.clock.path,)
                ],
              ),),
          getAllRequests: (AllRequests allRequestsData) => Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.padding10),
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
                  if (allRequestsData.data?.acceptedRequests?.data?.length ==0)
                     Center(child: Text(context.l10n.noAcceptedRequests))
                  else SizedBox(
                    height:
                    // context.screenHeight > 855 ?
                    // context.screenHeight * AppDimens.alpha09 :
                    context.screenHeight * AppDimens.alpha12,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount:
                      allRequestsData.data?.acceptedRequests?.data?.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            title: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.name}',
                            // this value from backend
                            date: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.transactionDate}',
                            no: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.id}',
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
                  if (allRequestsData.data?.rejectedRequests?.data?.length ==0)
                     Center(child: Text(context.l10n.noRejectedRequests))
                  else SizedBox(
                    height:
                    // context.screenHeight > 855 ?
                    // context.screenHeight * AppDimens.alpha09 :
                    context.screenHeight * AppDimens.alpha12,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: allRequestsData.data?.rejectedRequests?.
                      data?.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            title: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.name}',
                            date: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.transactionDate}',
                            no: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.id}',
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
                  if (allRequestsData.data?.pendingRequests?.data?.length ==0)
                     Center(child: Text(context.l10n.pendingRequests))
                  else SizedBox(
                    height:
                    // context.screenHeight > 855 ?
                    // context.screenHeight * AppDimens.alpha09 :
                    context.screenHeight * AppDimens.alpha12,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: allRequestsData.data?.pendingRequests?.
                      data?.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            title: '${allRequestsData.data?.pendingRequests?.
                            data?[index]?.name}',
                            date: '${allRequestsData.data?.pendingRequests?.
                            data?[index]?.transactionDate}',
                            no: '${allRequestsData.data?.pendingRequests?.
                            data?[index]?.id}',
                            // this value from backend
                            image: Assets.images.clock.path,),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSmall20,),

                ],
              ),
            ),
          ),

          orElse: () {
            return Container();
          },
        );
      },
    );
  }
}
