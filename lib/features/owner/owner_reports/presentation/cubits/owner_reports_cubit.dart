import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

@injectable
class OwnerReportsCubit extends Cubit<OwnerReportsState> {
  OwnerReportsCubit() : super(const OwnerReportsState());


  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}
