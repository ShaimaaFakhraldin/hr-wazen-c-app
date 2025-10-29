import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner_reports/presentation/cubits/owner_reports_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class OwnerReportsCubit extends Cubit<OwnerReportsState> {
  OwnerReportsCubit() : super(const OwnerReportsState.initial());
}
