import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';

import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';

class DeclinedRequestsWidget extends StatefulWidget {
  const DeclinedRequestsWidget({super.key});

  @override
  State<DeclinedRequestsWidget> createState() => _DeclinedRequestsWidgetState();
}

class _DeclinedRequestsWidgetState extends State<DeclinedRequestsWidget> {

  int currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;
  List<RejectedRequestsModelDataRejectedRequestsData?>? items = [];
  List<RejectedRequestsModelDataRejectedRequestsData?>? newData;

  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    fetchData();
    _controller.addListener((){
      if (_controller.position.pixels >=
          _controller.position.maxScrollExtent - 100) {
        if (hasMore && !isLoading) {
          currentPage++;
          fetchData();
        }
      }
    });

    super.initState();
  }

  Future<void> fetchData({bool isRefresh = false}) async {
    if (isLoading) return;

    if (isRefresh) {
      currentPage = 1;
      hasMore = true;
      items?.clear();
    }
    await context.read<RequestsCubit>().loadRejectedRequestsData(
        MyPaginatedRequestsData(
            pageSize: 6,
            pageNumber: currentPage,
            requestType: 'rejected'
        ));
    isLoading = true;

  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestsCubit, RequestsState>(
      listener: (context, state) {
        state.maybeWhen(
            getRejectedRequests: (RejectedRequestsModel pendingNewData){
              newData =pendingNewData.data!.rejectedRequests!.data;
              if (items!.length < pendingNewData.data!.rejectedRequests!.pagination!.total!) {
                hasMore = true;
              }else{
                hasMore = false;
              }
              if(newData!.length >0){
                if(items!.contains(newData?.first)){
                }else{
                  items?.addAll(newData!);
                }
              }


              isLoading = false;
            },
            orElse: (){}
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          loading: () =>
              LoadingListView(child:
          AcceptedDeclinedRequestsWidget(
            isLoading: true,
            title: 'abdelrhman elkasaby',
            type: 'vvvvv',
            date: '02/02/2022',
            no: '102345',
            image: Assets.images.declinedCircle.path, startDate: '', endDate: ''
            , requestProgress: '', note: '',)),
          getRejectedRequests: (RejectedRequestsModel
          pendingRequest)=>items!.isNotEmpty ?ListView.builder(
              controller: _controller,
              physics: const BouncingScrollPhysics(),
              itemCount: items?.length,
              itemBuilder: (context, index) =>
                  AcceptedDeclinedRequestsWidget(
                      isLoading: false,
                    title: '${items?[index]?.name}',
                    type: '${items?[index]?.typeName}',
                    date: '${items?[index]?.transactionDate}',
                    no: '${items?[index]?.id}',
                    image:Assets.images.declinedCircle.path,
                    startDate: '${items?[index]?.transactionDate}', endDate: '',
                    requestProgress: '${items?[index]?.requestProgressName}',
                    note: '${items?[index]?.noteAr}',)
          ): Text(context.l10n.noRejectedRequests,textAlign: TextAlign.center,
            style: const TextStyle(
            fontSize: AppDimens.iDefault,
            fontWeight: FontWeight.bold
          ),),
          orElse: () {
            return Container();
          },
        );
      },
    );
  }
}
