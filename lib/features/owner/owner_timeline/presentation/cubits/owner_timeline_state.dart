import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';

part 'owner_timeline_state.freezed.dart';


@freezed
class OwnerTimelineState with _$OwnerTimelineState {
  const factory OwnerTimelineState({
    @Default(0) int selectedIndex,
    @Default(false) bool isLoading,
    String? error,
    FinancialSummaryEntityData? summaryData,
    DashboardSummary? dashboardSummaryData,
    @Default(false) bool isDashboardSummaryLoading,
    ActiveClosedProjectsModelData? activeCloseData,
    @Default(false) bool isActiveClosedLoading,
    List<ProjectsProgressModelData>? projectProgressData,
    @Default(false) bool isProjectProgressLoading,
  }) = _OwnerTimelineState;
}