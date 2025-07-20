import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/reports/presentation/cubits/reports_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super(const ReportsState.initial());
}
