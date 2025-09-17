import 'package:hr_wazen/features/reports/data/models/reports_data_entity.dart';

abstract class ReportsSource {
  Future<ReportsDataEntity> getReports(
      int reportType,
      );
}
