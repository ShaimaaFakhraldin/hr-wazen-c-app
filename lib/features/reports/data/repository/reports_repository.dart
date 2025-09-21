import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_entity.dart';

abstract class ReportsRepository {

  Future<Either<AppExceptions, ReportsDataEntity>>
  getReports(int reportType);
}
