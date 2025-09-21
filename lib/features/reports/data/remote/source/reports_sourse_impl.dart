import 'package:hr_wazen/features/reports/data/models/reports_data_entity.dart';
import 'package:hr_wazen/features/reports/data/remote/services/reports_service.dart';
import 'package:hr_wazen/features/reports/data/remote/source/reports_sourse.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ReportsSource)
class ReportsSourceImpl implements ReportsSource{
  ReportsSourceImpl(this._reportsService);
  final ReportsService _reportsService;

  @override
  Future<ReportsDataEntity> getReports(
      int reportType,
      ){
    return _reportsService.getReports(reportType);
  }
}
