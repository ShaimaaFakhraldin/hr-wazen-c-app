import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';
import 'package:skeletonizer/skeletonizer.dart';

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
          loading: ()=> Skeletonizer(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.fXS),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppDimens.fXS,),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.fXS,
                      ),
                      child: Text(context.l10n.acceptedRequests,
                        style: context.labelLarge?.copyWith(
                            fontSize: AppDimens.iDefault,
                            fontWeight: FontWeight.bold
                        ),),
                    ),
                    const SizedBox(height: AppDimens.fXS,),
                    SizedBox(
                      height:
                      context.screenHeight * AppDimens.a14,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount:2,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) =>
                            AcceptedDeclinedRequestsWidget(
                                isLoading: true,
                              title: 'xxxxxxxxxxxxx',
                              type: 'aaaaaaa',
                              // this value from backend
                              date: 'aaaaaaaaaaaaa',
                              no: 'aaaaa',
                                image: Assets.images.acceptCircle.path,
                              startDate: '',
                              endDate: '',
                              requestProgress: '',
                              note: '',),
                      ),
                    ),
                    const SizedBox(height: AppDimens.x2s,),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.fXS,
                      ),
                      child: Text(context.l10n.declinedRequests,
                        style: context.labelLarge?.copyWith(
                            fontSize: AppDimens.iDefault,
                            fontWeight: FontWeight.bold
                        ),),
                    ),
                    const SizedBox(height: AppDimens.fXS,),
                     SizedBox(
                      height:
                      context.screenHeight * AppDimens.a14,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: 2,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) =>
                            AcceptedDeclinedRequestsWidget(
                              title: 'aaaaaaaaa',
                              type: 'aaaaaaa',
                              date: 'aaaaaaaa',
                              isLoading: true,
                              no: 'aaaaaaaa',
                              // this value from backend
                              image: Assets.images.declinedCircle.path,
                              startDate: '', endDate: '',
                              requestProgress: '', note: '',),
                      ),
                    ),
                    const SizedBox(height: AppDimens.x2s,),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.fXS,
                      ),
                      child: Text(context.l10n.pendingRequests,
                        style: context.labelLarge?.copyWith(
                            fontSize: AppDimens.iDefault,
                            fontWeight: FontWeight.bold
                        ),),
                    ),
                    const SizedBox(height: AppDimens.fXS,),
                      SizedBox(
                      height:
                      context.screenHeight * AppDimens.a14,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: 3,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) =>
                            AcceptedDeclinedRequestsWidget(
                              title: '2222222',
                                type: 'aaaaaaa',
                              date: '222222222',
                              no: '22222222222',
                                isLoading: true,
                              // this value from backend
                                image: Assets.images.clock.path, startDate: '',
                              endDate: '', requestProgress: '', note: '',),
                      ),
                    ),
                    const SizedBox(height: AppDimens.x2s,),
                
                  ],
                ),
              ),
            ),
          ),
          getAllRequests: (AllRequests allRequestsData) => Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.fXS),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimens.fXS,),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.fXS,
                    ),
                    child: Text(context.l10n.acceptedRequests,
                      style: context.labelLarge?.copyWith(
                          fontSize: AppDimens.iDefault,
                          fontWeight: FontWeight.bold
                      ),),
                  ),
                  const SizedBox(height: AppDimens.fXS,),
                  if (allRequestsData.data?.acceptedRequests?.data?.length ==0)
                     Center(child: Text(context.l10n.noAcceptedRequests))
                  else SizedBox(
                    height:
                    context.screenHeight * AppDimens.a14,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount:
                      allRequestsData.data?.acceptedRequests?.data?.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            isLoading: false,
                            title: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.name}',
                            type: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.typeName}',
                            // this value from backend
                            date: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.transactionDate}',
                            no: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.id}',
                            image: Assets.images.acceptCircle.path,
                            startDate: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.transactionDate}',
                            endDate: '',
                            requestProgress: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.requestProgress}',
                            note: '',),
                    ),
                  ),
                  const SizedBox(height: AppDimens.x2s,),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.fXS,
                    ),
                    child: Text(context.l10n.declinedRequests,
                      style: context.labelLarge?.copyWith(
                          fontSize: AppDimens.iDefault,
                          fontWeight: FontWeight.bold
                      ),),
                  ),
                  const SizedBox(height: AppDimens.fXS,),
                  if (allRequestsData.data?.rejectedRequests?.data?.length ==0)
                     Center(child: Text(context.l10n.noRejectedRequests))
                  else SizedBox(
                    height:
                    // context.screenHeight > 855 ?
                    // context.screenHeight * AppDimens.alpha09 :
                    context.screenHeight * AppDimens.a14,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: allRequestsData.data?.rejectedRequests?.
                      data?.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            isLoading: false,
                            title: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.name}',
                            type: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.typeName}',
                            date: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.transactionDate}',
                            no: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.id}',
                            // this value from backend
                            image: Assets.images.declinedCircle.path,
                            startDate: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.transactionDate}', endDate: '',
                            requestProgress: '${allRequestsData.data?.rejectedRequests?.
                            data?[index]?.requestProgressName}'
                            , note: '',),
                    ),
                  ),
                  const SizedBox(height: AppDimens.x2s,),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.fXS,
                    ),
                    child: Text(context.l10n.pendingRequests,
                      style: context.labelLarge?.copyWith(
                          fontSize: AppDimens.iDefault,
                          fontWeight: FontWeight.bold
                      ),),
                  ),
                  const SizedBox(height: AppDimens.fXS,),
                  if (allRequestsData.data?.pendingRequests?.data?.length ==0)
                     Center(child: Text(context.l10n.pendingRequests))
                  else SizedBox(
                    height:
                    // context.screenHeight > 855 ?
                    // context.screenHeight * AppDimens.alpha09 :
                    context.screenHeight * AppDimens.a14,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: allRequestsData.data?.pendingRequests?.
                      data?.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) =>
                          AcceptedDeclinedRequestsWidget(
                            isLoading: false,
                            title: '${allRequestsData.data?.pendingRequests?.
                            data?[index]?.name}',
                            type: '${allRequestsData.data?.acceptedRequests?.
                            data?[index]?.typeName}',
                            date: '${allRequestsData.data?.pendingRequests?.
                            data?[index]?.transactionDate}',
                            no: '${allRequestsData.data?.pendingRequests?.
                            data?[index]?.id}',
                            // this value from backend
                            image: Assets.images.clock.path,
                            startDate: '${allRequestsData.data?.pendingRequests?.
                            data?[index]?.transactionDate}',
                            endDate: '',
                            requestProgress: '${allRequestsData.data?.pendingRequests?.
                          data?[index]?.requestProgressName}',
                            note: '',),
                    ),
                  ),
                  const SizedBox(height: AppDimens.x2s,),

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
