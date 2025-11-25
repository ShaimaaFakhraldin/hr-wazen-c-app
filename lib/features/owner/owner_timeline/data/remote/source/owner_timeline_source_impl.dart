import 'package:hr_wazen/features/owner/owner_timeline/data/model/financial_summary_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/remote/services/owner_timeline_service.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/remote/source/owner_timeline_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OwnerTimelineSource)
class OwnerTimelineSourceImpl implements OwnerTimelineSource {
  OwnerTimelineSourceImpl(this._ownerTimelineService);

  final OwnerTimelineService _ownerTimelineService;

  @override
  Future<FinancialSummaryEntity> getOwnerFinancialSummary() {
   return _ownerTimelineService.getOwnerFinancialSummary();
  }
}
