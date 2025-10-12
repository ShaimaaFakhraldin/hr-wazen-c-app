import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/l10n/arb/app_localizations.dart';
import 'package:hr_wazen/features/reports/data/enums/reports_type.dart';
import 'package:hr_wazen/features/reports/domain/use_cases/reports_use_case.dart';
import 'package:hr_wazen/features/reports/presentation/cubits/reports_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit(this._reportsUseCase) : super(const ReportsState.initial());
  final ReportsUseCase _reportsUseCase;
  String? selectedItem ;
  ReportType? selectedType;// Default

  Future<void> fetchReports( ReportType? type) async {
    if (type == null) {
      emit(const ReportsState.error('Invalid report type'));
      return;
    }

    selectedType = type;
    emit(const ReportsState.loading());
    try {
      final response = await  _reportsUseCase.execute(reportType: type!.value);
      response.fold(
            (failure) {
          emit(ReportsState.error(
             failure.message ?? 'Unexpected error',
          ));
        },
            (data) {
              switch (type) {
                case ReportType.attendance:
                  emit(ReportsState.attendanceLoaded(data.data ?? []));
                  break;
                case ReportType.permissions:
                  emit(ReportsState.permissionsLoaded(data.data ?? []));
                  break;
                case ReportType.holidays:
                  emit(ReportsState.holidaysLoaded(data.data ?? []));
                  break;
                case ReportType.finance:
                  emit(ReportsState.financeLoaded(data.data ?? []));
                  break;
                case ReportType.overTime:
                  emit(ReportsState.overTimeLoaded(data.data ?? []));
                  break;
                case ReportType.files:
                  emit(ReportsState.filesLoaded(data.data ?? []));
                  break;
              };
            }
            );
    } catch (e) {
      emit(ReportsState.error('Failed to load ${type!.name}'));
    }
  }


  Future<void> fetchByItem(BuildContext context, String title) async {
    final l10n = context.l10n;
    selectedItem = title;
    final type = _mapItemToType(title, l10n);
    await fetchReports(type);
  }

  @override
  void emit(ReportsState state) {
    if (isClosed) return;
    super.emit(state);
  }
}

ReportType _mapItemToType(String item, AppLocalizations l10n) {
  if (item == l10n.attendance) return ReportType.attendance;
  if (item == l10n.holidays) return ReportType.holidays;
  if (item == l10n.files) return ReportType.files;
  if (item == l10n.finance) return ReportType.finance;
  if (item == l10n.overTime) return ReportType.overTime;
  if (item == l10n.permissions) return ReportType.permissions;
  return ReportType.attendance; // default
}
