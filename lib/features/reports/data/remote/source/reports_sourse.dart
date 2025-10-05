import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';

abstract class ReportsSource {
  Future<ReportsDataEntity> getReports(
      int reportType,
      );
}
