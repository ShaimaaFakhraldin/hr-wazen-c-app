part of 'owner_credit_cubit.dart';

@freezed
class OwnerCreditState with _$OwnerCreditState {
  const factory OwnerCreditState({
    @Default(false) bool creditStatisticLoading,
    @Default(false) bool isLoadingDocument,
    @Default(false) bool isRefreshing,
    @Default(1) int page,
    @Default(true) bool hasMoreDocuments,
    DocumentModel? documentModel,
    String? error,
    CreditsRateModel? creditModel,
  }) = _OwnerCreditState;
}
