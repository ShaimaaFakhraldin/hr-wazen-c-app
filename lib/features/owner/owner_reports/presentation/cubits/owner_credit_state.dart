part of 'owner_credit_cubit.dart';

@freezed
class OwnerCreditState with _$OwnerCreditState {
  const factory OwnerCreditState({
    @Default(false) bool creditStatisticLoading,
    @Default(false) bool isLoadingDocument,
    DocumentModel? documentModel,
    CreditsRateModel? creditModel,
    String? error,
  }) = _OwnerCreditState;
}
