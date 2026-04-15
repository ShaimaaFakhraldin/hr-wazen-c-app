import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';

import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';
class PendingRequestsWidget extends StatefulWidget {
  const PendingRequestsWidget({super.key});

  @override
  State<PendingRequestsWidget> createState() => _PendingRequestsWidgetState();
}

class _PendingRequestsWidgetState extends State<PendingRequestsWidget> {

  int currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;
  List<PendingRequestsModelDataPendingRequestsData?>? items = [];
  List<PendingRequestsModelDataPendingRequestsData?>? newData;

  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    fetchData();
    _controller.addListener((){

      if (_controller.position.pixels >= _controller.position.maxScrollExtent - 200) {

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
    await context.read<RequestsCubit>().loadPendingRequestsData(
        MyPaginatedRequestsData(
            pageSize: 15,
            pageNumber: currentPage,
            requestType: 'pending'
        ));
    isLoading = true;

  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestsCubit, RequestsState>(
      listener: (context, state) {
        state.maybeWhen(
            getPendingRequests: (PendingRequestsModel pendingNewData){
              newData =pendingNewData.data!.pendingRequests!.data;
              if (items!.length < pendingNewData.data!.pendingRequests!.pagination!.total!) {
                hasMore = true;
              }else{
                hasMore = false;
              }
              if(newData!.length > 0){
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
            title: 'abdelrhman elkasaby',
            date: '02-02-2022',
            type: 'gggg',
            no: '123456',
              isLoading: true,
              image: Assets.images.clock.path, startDate: '', endDate: '', requestProgress: '', note: '',)),
          getPendingRequests: (PendingRequestsModel
          pendingRequest)=>items!.length > 0 ?ListView.builder(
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
                    image:Assets.images.clock.path,
                    startDate: '${items?[index]?.startDate??items?[index]?.transactionDate}',
                    endDate: items?[index]?.endDate??'',
                    requestProgress: '${items?[index]?.requestProgressName}',
                    note: '${items?[index]?.noteAr}',)
          ): Text(context.l10n.noPendingRequests,textAlign: TextAlign.center,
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
