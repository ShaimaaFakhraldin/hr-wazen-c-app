
import 'package:hr_wazen/features/owner/owner_timeline/data/model/financial_summary_entity.dart';

abstract class OwnerTimelineSource {
  Future<FinancialSummaryEntity> getOwnerFinancialSummary();

}
