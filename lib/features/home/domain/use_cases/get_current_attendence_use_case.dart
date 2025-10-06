import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/home/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/home/data/repository/home_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCurrentAttendenceUseCase {
  const GetCurrentAttendenceUseCase(this._homeRepository);

  final HomeRepository _homeRepository;

  Future<Either<AppExceptions, GetCurrentAttendenceModel>> execute({
    required String date,
  }) {
    return _homeRepository.getCurrentAttendance(date);
  }
}