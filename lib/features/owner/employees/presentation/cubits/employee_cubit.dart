import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/employees/employees.dart';
import 'package:injectable/injectable.dart';


@injectable
class EmployeeCubit extends Cubit<EmployeeState> {
  EmployeeCubit() : super(const EmployeeState.initial());
}
