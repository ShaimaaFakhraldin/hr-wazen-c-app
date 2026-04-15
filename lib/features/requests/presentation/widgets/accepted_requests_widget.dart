import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';

class AcceptedRequestsWidget extends StatefulWidget {
  const AcceptedRequestsWidget({super.key});

  @override
  State<AcceptedRequestsWidget> createState() => _AcceptedRequestsWidgetState();
}

class _AcceptedRequestsWidgetState extends State<AcceptedRequestsWidget> {

  int currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;
  List<AcceptedRequestsModelDataAcceptedRequestsData?>? items = [];
  List<AcceptedRequestsModelDataAcceptedRequestsData?>? newData;

  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    fetchData();
    _controller.addListener((){
      if (_controller.position.pixels >=
          _controller.position.maxScrollExtent - 200) {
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
    await context.read<RequestsCubit>().loadAcceptedRequestsData(
        MyPaginatedRequestsData(
            pageSize: 15,
            pageNumber: currentPage,
            requestType: 'accepted'
        ));
    isLoading = true;
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestsCubit, RequestsState>(
      listener: (context, state) {
        state.maybeWhen(
          getAcceptedRequests: (AcceptedRequestsModel pendingNewData){
            newData =pendingNewData.data!.acceptedRequests!.data;
            if (items!.length <
                pendingNewData.data!.acceptedRequests!.pagination!.total!) {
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
            title: 'abdelrhman elkasaby',
            date: '20/02/2025',
              type: 'test',
            no: '12345',
              isLoading: true,
              image: Assets.images.acceptCircle.path,
                startDate: '',
                endDate: '',
                requestProgress: '',
                note: ''
          ),),
          getAcceptedRequests: (AcceptedRequestsModel
          pendingRequest)=>items!.length >0 ?ListView.builder(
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
                    image:Assets.images.acceptCircle.path,
                    startDate: '${items?[index]?.transactionDate}',
                    endDate: '',
                    requestProgress: '${items?[index]?.requestProgress}',
                    note: '${items?[index]?.noteAr}',)
          ): Text(context.l10n.noAcceptedRequests,textAlign: TextAlign.center,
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
