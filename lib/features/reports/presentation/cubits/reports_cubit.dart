import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/reports/data/dummy/reports_sample_data.dart';
import 'package:hr_wazen/features/reports/presentation/cubits/reports_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super(const ReportsState.initial());
  String selectedItem = 'Attendance'; // Default

  // Future<void> loadDate() async {
  //   emit(ReportsState.loadDataList(ReportsData.getReportsData()));

  Future<void> loadReports() async {
      final data = ReportsData.getReportsData();
      emit(ReportsState.loadDataList(
        data,'Attendance',
      ));
    }

  Future<void>  changeSelectedItem(String item) async {
      state.maybeWhen(
        loadDataList: (data, selectedItem) {
          emit(ReportsState.loadDataList(
            data,
             item,
          ));
        },
        orElse: () {},
      );
    }
  }