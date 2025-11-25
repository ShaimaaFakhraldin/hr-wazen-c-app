import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/financial_summary_entity.dart';

part 'owner_timeline_state.freezed.dart';


@freezed
class OwnerTimelineState with _$OwnerTimelineState {
  const factory OwnerTimelineState({
    @Default(0) int selectedIndex,
    @Default(false) bool isLoading,
    String? error,
    FinancialSummaryEntityData? summaryData,
  }) = _OwnerTimelineState;
}