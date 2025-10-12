import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';
import 'package:hr_wazen/features/reports/data/remote/source/reports_sourse.dart';
import 'package:hr_wazen/features/reports/data/repository/reports_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ReportsRepository)
class ReportsRepositoryImpl implements ReportsRepository{
  ReportsRepositoryImpl(this._reportsSource);
  final ReportsSource _reportsSource;


  @override
  Future<Either<AppExceptions, ReportsDataEntity>>
  getReports(int reportType) async{
    try
    {
      final response = await _reportsSource.getReports(reportType);
      return Right(response);
    }
    catch(e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
