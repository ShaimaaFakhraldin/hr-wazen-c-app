
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OwnerTimelineSource)
class OwnerTimelineSourceImpl implements OwnerTimelineSource {
  OwnerTimelineSourceImpl(this._ownerTimelineService);

  final OwnerTimelineService _ownerTimelineService;

  @override
  Future<FinancialSummaryEntity> getOwnerFinancialSummary() {
   return _ownerTimelineService.getOwnerFinancialSummary();
  }
  @override
  Future<DashboardSummary> getOwnerDashBoardSummary(String date) {
    return _ownerTimelineService.getOwnerDashBoardSummary(date);
  }
  @override
  Future<ActiveClosedProjectsModel>getActiveClosedProjects(){
    return _ownerTimelineService.getActiveClosedProjects();
  }
  @override
  Future<ProjectsProgressModel>getProjectsProgress(){
    return _ownerTimelineService.getProjectsProgress();
  }
}
