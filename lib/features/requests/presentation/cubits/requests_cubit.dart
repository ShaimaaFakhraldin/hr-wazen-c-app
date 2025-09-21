import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/requests/data/models/accepted_requests_model.dart';
import 'package:hr_wazen/features/requests/data/models/all_requests.dart';
import 'package:hr_wazen/features/requests/data/models/my_paginated_requests_data.dart';
import 'package:hr_wazen/features/requests/data/models/pending_requests_model.dart';
import 'package:hr_wazen/features/requests/data/models/rejected_requests_model.dart';
import 'package:hr_wazen/features/requests/domain/use_cases/get_accepted_requests_use_case.dart';
import 'package:hr_wazen/features/requests/domain/use_cases/get_pending_requests_use_case.dart';
import 'package:hr_wazen/features/requests/domain/use_cases/get_rejected_requests_use_case.dart';
import 'package:hr_wazen/features/requests/domain/use_cases/get_requests_use_case.dart';
import 'package:injectable/injectable.dart';

part 'requests_state.dart';
part 'requests_cubit.freezed.dart';

@injectable
class RequestsCubit extends Cubit<RequestsState> {
  RequestsCubit(this.getRequestsUseCase,this.getPendingRequestsUseCase,
      this.getAcceptedRequestsUseCase,this.getRejectedRequestsUseCase)
      : super(const RequestsState.initial());
  final GetRequestsUseCase getRequestsUseCase;
  final GetPendingRequestsUseCase getPendingRequestsUseCase;
  final GetAcceptedRequestsUseCase getAcceptedRequestsUseCase;
  final GetRejectedRequestsUseCase getRejectedRequestsUseCase;

  loadAllRequestsData() async {
    emit(const RequestsState.loading());
    final response = await getRequestsUseCase.execute();
    response.fold((_) {}, (AllRequests allRequestsModel) {
      emit(RequestsState.getAllRequests(allRequestsModel));
    });
  }

  loadPendingRequestsData(MyPaginatedRequestsData myPaginatedRequestsData)
  async {
    emit(const RequestsState.loading());
    final response = await getPendingRequestsUseCase.execute(
        myPaginatedRequestsData: myPaginatedRequestsData);
    response.fold((_) {}, (
        PendingRequestsModel allPendingRequestsModel) {
      emit(RequestsState.getPendingRequests(allPendingRequestsModel));
    });
  }

  loadAcceptedRequestsData(MyPaginatedRequestsData myPaginatedRequestsData)
  async {
    emit(const RequestsState.loading());
    final response = await getAcceptedRequestsUseCase.execute(
        myPaginatedRequestsData: myPaginatedRequestsData);
    response.fold((_) {}, (
        AcceptedRequestsModel allAcceptedRequestsModel) {
      emit(RequestsState.getAcceptedRequests(allAcceptedRequestsModel));
    });
  }

  loadRejectedRequestsData(MyPaginatedRequestsData myPaginatedRequestsData)
  async {
    emit(const RequestsState.loading());
    final response = await getRejectedRequestsUseCase.execute(
        myPaginatedRequestsData: myPaginatedRequestsData);
    response.fold((_) {}, (
        RejectedRequestsModel rejectedRequestsData) {
      emit(RequestsState.getRejectedRequests(rejectedRequestsData));
    });
  }

}
